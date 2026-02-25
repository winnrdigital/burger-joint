# Coding Strategy - Kilo vs Sonnet

When starting a new project, I'll suggest the right tool based on the work:

## Use Kilo CLI When:
- **Generating full projects** from scratch (websites, apps, scripts)
- **Quick implementations** needed (MVP, proof-of-concept)
- **Code generation/scaffolding** (boilerplate, repetitive patterns)
- **Refactoring existing code** (cleanup, optimization)
- **Full-stack implementations** (frontend + backend + deployment)
- **Working with familiar stacks** (WordPress, React, Node, etc.)
- **Time is priority** (fast shipping over perfection)

**Best for:** Practical, production-ready code generation

## Use Sonnet When:
- **Architecture decisions** (system design, choosing technologies)
- **Complex algorithms** (performance-critical, intricate logic)
- **Security-sensitive code** (auth, encryption, vulnerabilities)
- **Code review/evaluation** (finding bugs, suggesting improvements)
- **Edge case handling** (unusual scenarios, error handling)
- **Performance optimization** (bottleneck analysis, tuning)
- **Mentoring/teaching** (explaining concepts, design patterns)
- **Debugging complex issues** (tricky bugs, race conditions)

**Best for:** Strategic decisions, security, complex reasoning

## Hybrid Approach:
1. **Sonnet** → Design architecture & validate approach
2. **Kilo** → Generate the code fast
3. **Sonnet** → Review for security & edge cases
4. **Kilo** → Refactor/optimize if needed

## My Default Suggestion:
I'll analyze the project and **recommend upfront**. E.g.:
> "This is a WordPress site rebuild — **Kilo will be fastest**. Give me the requirements and I'll scaffold it."
> 
> Or:
> "This needs careful API design and security hardening — **let's use Sonnet first** for architecture, then Kilo for implementation."

**Ask me:** "What should we use for this project?" and I'll evaluate it.
