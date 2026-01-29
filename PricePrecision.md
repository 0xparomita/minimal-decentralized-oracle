When pushing prices to this oracle, it is standard practice to use a fixed-point 
integer with 8 decimals (e.g., $2500.00 is pushed as 250000000000). 

Consumers must ensure their math accounts for these decimals to prevent 
precision loss or overflow errors.
