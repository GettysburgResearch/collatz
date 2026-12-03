// Verify an additions-only reverse unit propagation certificate for a DIMACS CNF.
// Compile with c++ -O2 -std=c++17 check_seam_rup.cpp -o check_seam_rup.
#include <algorithm>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>

using Clause = std::vector<int>;

class UnitPropagation {
    std::vector<Clause> clauses;
    std::vector<std::vector<int>> watched;
    std::vector<signed char> assignment;
    std::vector<int> trail;
    bool inconsistent = false;

    int slot(int lit) const { return 2 * std::abs(lit) + (lit < 0); }
    int value(int lit) const { return lit > 0 ? assignment[lit] : -assignment[-lit]; }

    bool assign(int lit) {
        if (value(lit) != 0) return value(lit) > 0;
        assignment[std::abs(lit)] = lit > 0 ? 1 : -1;
        trail.push_back(lit);
        return true;
    }

    bool propagate(std::size_t next) {
        while (next < trail.size()) {
            int false_lit = -trail[next++];
            auto& watching = watched[slot(false_lit)];
            for (std::size_t i = 0; i < watching.size();) {
                int id = watching[i];
                auto& clause = clauses[id];
                if (clause[1] != false_lit) std::swap(clause[0], clause[1]);
                if (clause[1] != false_lit) throw std::runtime_error("broken watch");
                if (value(clause[0]) > 0) { ++i; continue; }
                auto replacement = std::find_if(clause.begin() + 2, clause.end(),
                    [&](int lit) { return value(lit) >= 0; });
                if (replacement != clause.end()) {
                    std::swap(clause[1], *replacement);
                    watched[slot(clause[1])].push_back(id);
                    watching[i] = watching.back();
                    watching.pop_back();
                } else {
                    if (!assign(clause[0])) return false;
                    ++i;
                }
            }
        }
        return true;
    }

public:
    explicit UnitPropagation(int n) : watched(2*n + 2), assignment(n + 1, 0) {}

    void add(Clause clause) {
        if (inconsistent) return;
        for (int lit : clause) if (value(lit) > 0) return;
        clause.erase(std::remove_if(clause.begin(), clause.end(),
                    [&](int lit) { return value(lit) < 0; }), clause.end());
        if (clause.empty()) { inconsistent = true; return; }
        if (clause.size() == 1) {
            std::size_t fixed = trail.size();
            inconsistent = !assign(clause[0]) || !propagate(fixed);
            return;
        }
        int id = static_cast<int>(clauses.size());
        watched[slot(clause[0])].push_back(id);
        watched[slot(clause[1])].push_back(id);
        clauses.push_back(std::move(clause));
    }

    bool reverse_unit_conflict(const Clause& clause) {
        if (inconsistent) return true;
        const auto fixed = trail.size();
        bool consistent = true;
        for (int lit : clause) if (!assign(-lit)) { consistent = false; break; }
        if (consistent) consistent = propagate(fixed);
        while (trail.size() > fixed) {
            assignment[std::abs(trail.back())] = 0;
            trail.pop_back();
        }
        return !consistent;
    }
};

bool read_clause(std::istream& source, int variables, Clause& clause) {
    clause.clear();
    int literal;
    if (!(source >> literal)) {
        if (source.eof()) return false;
        throw std::runtime_error("invalid literal");
    }
    while (literal != 0) {
        if (literal < -variables || literal > variables) throw std::runtime_error("literal out of range");
        clause.push_back(literal);
        if (!(source >> literal)) throw std::runtime_error("unterminated clause");
    }
    return true;
}

int main(int argc, char** argv) {
    try {
        if (argc != 3) throw std::runtime_error("expected formula.cnf proof.rup");
        std::ifstream source(argv[1]), proof(argv[2]);
        if (!source || !proof) throw std::runtime_error("could not open inputs");
        std::string p, format;
        int variables, count;
        if (!(source >> p >> format >> variables >> count) || p != "p" || format != "cnf" || variables < 1 || count < 1)
            throw std::runtime_error("bad DIMACS header");
        UnitPropagation engine(variables);
        Clause clause;
        for (int i = 0; i < count; ++i) {
            if (!read_clause(source, variables, clause)) throw std::runtime_error("missing input clause");
            engine.add(clause);
        }
        if (read_clause(source, variables, clause)) throw std::runtime_error("extra input clause");
        int learned = 0;
        bool finished = false;
        while (read_clause(proof, variables, clause)) {
            if (finished || !engine.reverse_unit_conflict(clause))
                throw std::runtime_error("invalid proof at addition " + std::to_string(learned + 1));
            ++learned;
            engine.add(clause);
            finished = clause.empty();
        }
        if (!finished) throw std::runtime_error("missing final contradiction");
        std::cout << "verified " << learned << " reverse unit propagation additions, ending with the empty clause\n";
    } catch (const std::exception& e) {
        std::cerr << e.what() << '\n';
        return 1;
    }
}
