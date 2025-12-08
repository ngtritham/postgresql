# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Purpose

This repository demonstrates PostgreSQL common challenges and solutions. It serves as a practical reference for database patterns, optimization techniques, and problem-solving approaches.

## Repository Structure

This is currently a new repository without established structure. When adding content, follow these guidelines:

### Organizing Demonstrations

- **SQL Scripts**: Store demonstration SQL files showing specific challenges and their solutions
- **Documentation**: Each challenge should include context about the problem, why it occurs, and how the solution addresses it
- **Examples**: Use realistic but simplified examples that clearly illustrate the concept
- **Performance Considerations**: Include relevant performance metrics or explain why certain approaches are preferred

### Expected Content Areas

Common PostgreSQL topics to cover may include:
- Query optimization and EXPLAIN analysis
- Index strategies (B-tree, GiST, GIN, BRIN)
- Transaction isolation levels and concurrency
- Partitioning strategies
- Full-text search
- JSON/JSONB operations
- Common table expressions (CTEs) and window functions
- Vacuum and maintenance operations
- Connection pooling and performance tuning

## Development Approach

When creating demonstrations:
1. Start with a clear problem statement
2. Show the problematic approach (if applicable)
3. Provide the solution with explanation
4. Include relevant PostgreSQL version information when features are version-specific
5. Use comments in SQL to explain non-obvious decisions
