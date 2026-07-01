import psycopg2
import pandas as pd

conn = psycopg2.connect(
    host="localhost",
    database="postgres",
    user="postgres",
    password="Typhoon11"
)
cur = conn.cursor()

df = pd.read_excel(
    r'C:\Users\their\OneDrive\Documents\Side Project 2\project2_raw_data.xlsx',
    sheet_name='comps'
)
df.columns = df.columns.str.lower().str.strip()
print(df.columns.tolist())
print(df.head())

for _, row in df.iterrows():
    cur.execute(
        "INSERT INTO market_data VALUES (%s, %s, %s)",
        (str(row['ticker']).strip(), 
         str(row['metric']).strip(), 
         float(row['value']))
    )

conn.commit()
print(f"Loaded {len(df)} rows successfully")
cur.close()
conn.close()