CREATE TABLE IF NOT EXISTS brands (
    brand_id SERIAL PRIMARY KEY,
    brand_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS cpus (
    cpu_id SERIAL PRIMARY KEY,
    brand_id INT REFERENCES brands(brand_id),
    cpu_name VARCHAR(150) NOT NULL,
    socket VARCHAR(50) NOT NULL,
    cores INT,
    threads INT,
    base_clock DECIMAL(4,2),
    boost_clock DECIMAL(4,2),
    tdp_watts INT,
    integrated_graphics BOOLEAN DEFAULT FALSE,
    price DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS motherboards (
    motherboard_id SERIAL PRIMARY KEY,
    brand_id INT REFERENCES brands(brand_id),
    motherboard_name VARCHAR(150) NOT NULL,
    socket VARCHAR(50) NOT NULL,
    chipset VARCHAR(50),
    ram_type VARCHAR(20) NOT NULL,
    max_ram_gb INT,
    form_factor VARCHAR(50),
    pcie_x16_slots INT,
    m2_slots INT,
    price DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS ram_modules (
    ram_id SERIAL PRIMARY KEY,
    brand_id INT REFERENCES brands(brand_id),
    ram_name VARCHAR(150) NOT NULL,
    ram_type VARCHAR(20) NOT NULL,
    capacity_gb INT,
    speed_mhz INT,
    sticks INT,
    price DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS gpus (
    gpu_id SERIAL PRIMARY KEY,
    brand_id INT REFERENCES brands(brand_id),
    gpu_name VARCHAR(150) NOT NULL,
    vram_gb INT,
    interface VARCHAR(50),
    recommended_psu_watts INT,
    length_mm INT,
    price DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS psus (
    psu_id SERIAL PRIMARY KEY,
    brand_id INT REFERENCES brands(brand_id),
    psu_name VARCHAR(150) NOT NULL,
    wattage INT NOT NULL,
    efficiency_rating VARCHAR(50),
    modular BOOLEAN,
    price DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS storage_drives (
    storage_id SERIAL PRIMARY KEY,
    brand_id INT REFERENCES brands(brand_id),
    storage_name VARCHAR(150) NOT NULL,
    storage_type VARCHAR(50),
    capacity_gb INT,
    interface VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS pc_cases (
    case_id SERIAL PRIMARY KEY,
    brand_id INT REFERENCES brands(brand_id),
    case_name VARCHAR(150) NOT NULL,
    form_factor_support VARCHAR(100),
    max_gpu_length_mm INT,
    price DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS saved_builds (
    build_id SERIAL PRIMARY KEY,
    build_name VARCHAR(150) NOT NULL,
    build_data JSONB NOT NULL,
    total_price DECIMAL(10,2) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO brands (brand_name)
VALUES 
('Intel'),
('AMD'),
('ASUS'),
('MSI'),
('Gigabyte'),
('Kingston'),
('Corsair'),
('NVIDIA'),
('Samsung'),
('Cooler Master')
ON CONFLICT (brand_name) DO NOTHING;

INSERT INTO cpus 
(brand_id, cpu_name, socket, cores, threads, base_clock, boost_clock, tdp_watts, integrated_graphics, price)
VALUES
(1, 'Intel Core i5-12400', 'LGA1700', 6, 12, 2.50, 4.40, 65, TRUE, 9500.00),
(1, 'Intel Core i5-12400F', 'LGA1700', 6, 12, 2.50, 4.40, 65, FALSE, 8500.00),
(2, 'AMD Ryzen 5 5600', 'AM4', 6, 12, 3.50, 4.40, 65, FALSE, 7500.00)
ON CONFLICT DO NOTHING;

INSERT INTO motherboards
(brand_id, motherboard_name, socket, chipset, ram_type, max_ram_gb, form_factor, pcie_x16_slots, m2_slots, price)
VALUES
(3, 'ASUS PRIME H610M-K D4', 'LGA1700', 'H610', 'DDR4', 64, 'Micro-ATX', 1, 1, 5200.00),
(4, 'MSI PRO B660M-A DDR4', 'LGA1700', 'B660', 'DDR4', 128, 'Micro-ATX', 1, 2, 7800.00),
(5, 'Gigabyte B550M DS3H', 'AM4', 'B550', 'DDR4', 128, 'Micro-ATX', 1, 2, 6200.00)
ON CONFLICT DO NOTHING;

INSERT INTO ram_modules
(brand_id, ram_name, ram_type, capacity_gb, speed_mhz, sticks, price)
VALUES
(6, 'Kingston Fury Beast 8GB DDR4 3200MHz', 'DDR4', 8, 3200, 1, 1200.00),
(6, 'Kingston Fury Beast 16GB DDR4 3200MHz 2x8GB', 'DDR4', 16, 3200, 2, 2400.00),
(7, 'Corsair Vengeance 16GB DDR5 5600MHz', 'DDR5', 16, 5600, 1, 3200.00)
ON CONFLICT DO NOTHING;

INSERT INTO gpus
(brand_id, gpu_name, vram_gb, interface, recommended_psu_watts, length_mm, price)
VALUES
(8, 'NVIDIA GeForce GTX 1650 4GB', 4, 'PCIe x16', 300, 170, 8500.00),
(8, 'NVIDIA GeForce RTX 3050 8GB', 8, 'PCIe x16', 450, 242, 13500.00),
(8, 'NVIDIA GeForce RTX 4060 8GB', 8, 'PCIe x16', 550, 245, 18000.00)
ON CONFLICT DO NOTHING;

INSERT INTO psus
(brand_id, psu_name, wattage, efficiency_rating, modular, price)
VALUES
(7, 'Corsair CV450 450W 80+ Bronze', 450, '80+ Bronze', FALSE, 2600.00),
(7, 'Corsair CV550 550W 80+ Bronze', 550, '80+ Bronze', FALSE, 3100.00),
(10, 'Cooler Master MWE 650W 80+ Bronze', 650, '80+ Bronze', FALSE, 3800.00)
ON CONFLICT DO NOTHING;

INSERT INTO storage_drives
(brand_id, storage_name, storage_type, capacity_gb, interface, price)
VALUES
(9, 'Samsung 870 EVO 500GB SATA SSD', 'SSD', 500, 'SATA', 2500.00),
(9, 'Samsung 980 1TB NVMe SSD', 'SSD', 1000, 'M.2 NVMe', 4200.00),
(6, 'Kingston NV2 500GB NVMe SSD', 'SSD', 500, 'M.2 NVMe', 2100.00)
ON CONFLICT DO NOTHING;

INSERT INTO pc_cases
(brand_id, case_name, form_factor_support, max_gpu_length_mm, price)
VALUES
(10, 'Cooler Master MasterBox Q300L', 'Micro-ATX, Mini-ITX', 360, 2500.00),
(7, 'Corsair 4000D Airflow', 'ATX, Micro-ATX, Mini-ITX', 360, 5200.00)
ON CONFLICT DO NOTHING;
