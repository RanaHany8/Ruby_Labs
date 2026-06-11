# LifeTrack — SOLID Event Router System

This is the implementation of **Phase 3 — Architect Mode** for the Ruby Lab. The project fully adheres to the combined **Observer** and **Strategy** design patterns, demonstrating strict adherence to all five **SOLID** principles.

---

## SOLID Self-Check

- [x] **S (Single Responsibility Principle):** Each class has exactly one reason to change. The `ConsoleHandler` only handles terminal layout, the `FileHandler` only touches the disk filesystem, and the `EventRouter` is purely responsible for broadcasting notifications without holding any business or menu logic.
- [x] **O (Open / Closed Principle):** We successfully integrated the third output (`StatsHandler`) by creating one new standalone file. We did not touch, break, or open the `EventRouter` class to add this new feature.
- [x] **L (Liskov Substitution Principle):** All handler objects are interchangeable. The `EventRouter` can call `.handle(event)` on any registered output uniformly without needing to know its concrete subtype or expecting side effects.
- [x] **I (Interface Segregation Principle):** The shared abstract interface (`BaseHandler`) enforces exactly one lean, purposeful method (`handle`). No handler is forced to implement or inherit actions it doesn't utilize.
- [x] **D (Dependency Inversion Principle):** The `EventRouter` does not depend on hardcoded low-level modules like `ConsoleHandler` or `FileHandler`. Instead, it relies purely on the `BaseHandler` abstraction. A search for concrete handler names inside the router file yields exactly zero results.

---

## Bonus — The Architect's Test Answers

1. **What would you name the new class and where would it live?**
   * **Answer:** The new class would be named `SlackHandler`. It would live in a completely new and independent file named `slack_handler.rb` inside the core project directory.

2. **What is the one method it must implement?**
   * **Answer:** It must implement the `handle(event)` method, conforming exactly to the contract established by the abstract `BaseHandler` class.

3. **List every existing file you would open to plug it in.**
   * **Answer:** I would only open ONE single existing file: `main.rb` (the system's entry point/composition root) to add the require statement and wire it up using `router.register_handler(SlackHandler.new)`.

4. **If that list includes the router or the shared interface — stop. Name the violated principle and fix the design before touching any code.**
   * **Answer:** The list does NOT include either the `EventRouter` or the `BaseHandler` interface. If it did, it would violate the **Open/Closed Principle (OCP)**. Because our system is decoupled via the Observer and Strategy patterns, the router is completely closed for modification but open for extension.