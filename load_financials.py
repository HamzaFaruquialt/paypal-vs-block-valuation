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
    sheet_name='financials'
)
df.columns = df.columns.str.lower().str.strip()
print(df.columns.tolist())
print(df.head())

for _, row in df.iterrows():
    cur.execute(
        "INSERT INTO financials VALUES (%s, %s, %s, %s, %s)",
        (str(row['ticker']).strip(), int(row['fiscal_year']), 
         str(row['statement']).strip(), str(row['line_item']).strip(), 
         float(row['value']))
    )

conn.commit()
print(f"Loaded {len(df)} rows successfully")
cur.close()
conn.close()