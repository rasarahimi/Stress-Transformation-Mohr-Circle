# Mohr’s Circle & Plane Stress Transformation in MATLAB

This repository contains a MATLAB implementation of Mohr’s Circle for 2D (plane) stress transformation.  
The code computes transformed normal and shear stresses, principal stresses, and generates plots that visually match standard **Mechanics of Materials** textbook figures.

---
Here are the stress transformation formulas for 2D plane stress transformation.

![Theory](Figures/Theory.PNG)

##  What this project does

Given an initial state of stress at a point:

- Normal stress in the x-direction: σₓ
- Normal stress in the y-direction: σᵧ
- Shear stress on the xy-plane: τₓᵧ

the MATLAB code:

1. Computes:
   - Principal stresses σ₁ and σ₂
   - Angle of principal planes θₚ

2. Plots:
   - σₙ vs θ
   - τₙ vs θ
   - Full Mohr’s Circle with labeled points (C, A, B, D), radius R, and construction lines

3. Uses a fine grid and equal axis scaling so the plots are easy to compare with textbook solutions.

![MATLAB Plots](Figures/MATLAB_Figures.png)

In order to make comparison for validation, here is the example file.

![Hibbler book's example](Figures/Example.PNG)

How to run:
first of all copy the .m file exists in the repository to you MATLAB environment. You can change the values given as an input. comparison between the results and an example of mechanics of materials book have been done.



