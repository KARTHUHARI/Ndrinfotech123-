SELECT 
    id, 
    name, 
    created_at, 
    {{ get_row_number() }} AS row_number
FROM customers
