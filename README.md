# 🚛 Lift Problem PDDL Project 🏗️

**Course:** Artificial Intelligence — 4th Semester Assignment  
**Author:** Miltiadis Lefkopoulos  

---

This project defines a **container-lifting problem** using PDDL (Planning Domain Definition Language).  
The goal is to move containers between docks using a truck while respecting stacking rules 📦⬆️.

---

## 📂 Project Structure
#### liftDomain.pddl # PDDL domain file
#### liftProblem.pddl # PDDL problem file

---

## 🏗️ Domain: `liftDomain`

The domain describes the environment and possible actions.

### 🔹 Predicates

- `truck ?t` – defines a truck 🚚  
- `container ?c` – defines a container 📦  
- `dock ?d` – defines a dock 🏞️  
- `at ?c ?d` – container or truck at a dock  
- `has ?t ?c` – truck carrying container  
- `free ?t` – truck is free to carry a container  
- `on ?c1 ?c2` – container on top of another container  
- `top ?c` – container is topmost in stack  
- `on_ground ?c` – container is on ground  
- `road ?d1 ?d2` – road exists between docks 🛣️  

### 🔹 Actions

1. `move_truck` – move truck between docks if a road exists  
2. `load_truck_from_ground` – load a top container from ground onto the truck  
3. `unload_truck_on_ground` – unload a container from truck onto ground  
4. `stack` – stack one container on top of another  
5. `unstack` – remove a container from a stack onto the ground  

---

## 📌 Problem: `liftProblem`

### 🔹 Objects

- Trucks: `t` 🚚  
- Containers: `c1`, `c2`, `c3` 📦  
- Docks: `d1`, `d2`, `d3` 🏞️  

### 🔹 Initial State

- Truck `t` is at dock `d2` and free ✅  
- Containers are distributed across docks, with some stacked 📦⬆️  
- Roads exist between certain docks 🛣️  

### 🔹 Goal State

- Truck `t` must be at dock `d1` and free 🏁  
- All containers must be at dock `d3` in a specific stacking order 📦📦📦  