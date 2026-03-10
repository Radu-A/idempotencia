-- Tabla para manejar el saldo
CREATE TABLE IF NOT EXISTS wallets (
id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
user_id INT UNIQUE NOT NULL,
balance DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Tabla para el registro de transacciones (Logs)
CREATE TABLE IF NOT EXISTS transactions (
id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
wallet_id UUID REFERENCES wallets(id),
amount DECIMAL(12, 2) NOT NULL,
type VARCHAR(20) NOT NULL, -- 'deposit', 'withdrawal'
created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- TABLA CRÍTICA: Control de Idempotencia
CREATE TABLE IF NOT EXISTS idempotency_keys (
id UUID PRIMARY KEY, -- Aquí guardaremos el header que envíe el cliente
response_code INT NOT NULL,
response_body JSONB NOT NULL,
created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Insertar un usuario inicial para pruebas
INSERT INTO wallets (user_id, balance) VALUES (1, 1000.00) ON CONFLICT DO NOTHING;