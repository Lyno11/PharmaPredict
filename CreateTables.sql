Create table Manufacturer
(
    manufacturerID VARCHAR2(6),
    name VARCHAR2(255) NOT NULL,
    phone VARCHAR2(20) NOT NULL,
    email VARCHAR2(255) NOT NULL,
    address VARCHAR2(255) NOT NULL,
	    CONSTRAINT manufacturer_manufacturerID_pk PRIMARY KEY(manufacturerID),
	    CONSTRAINT manufacturer_email_ck
		    CHECK (email LIKE '%@%' AND email LIKE '%.%')
);

INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU01', 'Global Pharma Inc.', 18005550101, 'global@pharma.com', '100 Innovation Dr, Science City');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU02', 'Health Solutions LLC', 18005550202, 'health@solutions.net', '250 Wellness Ave, Med Town');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU03', 'Compounding Masters', 18005550303, 'masters@compounding.org', '75 Research Rd, Pharma Park');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU04', 'Biotech Innovations', 18005550404, 'biotech@innovate.biz', '45 Lab Lane, Genome Heights');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU05', 'Eastern Medicine Co.', 18005550505, 'eastern@med.co', '30 Sunrise Blvd, Nature Bay');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU06', 'Precision Labs', 18005550606, 'precision@labs.com', '99 Test St, Testing Grounds');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU07', 'United Drugs Group', 18005550707, 'united@drugs.net', '12 Global Pkwy, World Port');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU08', 'Pioneer Sciences', 18005550808, 'pioneer@science.com', '88 Discovery Way, Future Valley');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU09', 'Herbal Remedies Inc.', 18005550909, 'herbal@remedies.org', '55 Green St, Garden City');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU10', 'Quick Cure Corp.', 18005551010, 'quick@cure.biz', '20 Speedy Ave, Fast Lane');

CREATE table Medication
(
    ndcCode NUMBER(11),
    name VARCHAR2(255) NOT NULL,
    expiration_date DATE DEFAULT SYSDATE+365 NOT NULL,
    type VARCHAR2(10),
    manufacturerID VARCHAR2(6) NOT NULL REFERENCES Manufacturer(manufacturerID), --1-M
    format VARCHAR2(20),
    price NUMBER(10,2),
    quantity_available NUMBER(10) NOT NULL,
    description VARCHAR2(255),
        CONSTRAINT medication_ndccode_pk PRIMARY KEY(ndcCode),
        CONSTRAINT medication_type_ck
            CHECK (type IN ('brand', 'compounded', 'generic')),
        CONSTRAINT medication_format_ck
            CHECK (format IN ('oral', 'parenteral', 'topical', 'inhalation', 'other'))
);

INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description)
VALUES (1000111, 'PainAway 500mg', SYSDATE + 700, 'brand', 'MANU01', 'oral', 15.99, 5000, 'Fast-acting pain reliever.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description)
VALUES (1000222, 'VitaBoost C', SYSDATE + 900, 'generic', 'MANU02', 'oral', 8.50, 12000, 'Daily vitamin C supplement.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description)
VALUES (1000333, 'SkinGuard Cream', SYSDATE + 500, 'compounded', 'MANU03', 'topical', 24.75, 800, 'Dermatologist-prescribed cream.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description)
VALUES (1000444, 'Allergy Relief 10', SYSDATE + 800, 'generic', 'MANU01', 'oral', 4.99, 6500, 'Non-drowsy antihistamine.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description)
VALUES (1000555, 'Nebulizer Sol.', SYSDATE + 300, 'brand', 'MANU02', 'inhalation', 35.00, 1500, 'Solution for asthma treatment.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description)
VALUES (1000666, 'IM Antibiotic', SYSDATE + 450, 'generic', 'MANU03', 'parenteral', 110.25, 300, 'Intramuscular injection.');