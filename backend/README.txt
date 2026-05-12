Assembly PC - PostgreSQL-only exact schema version

This version has one component data source only:
Frontend -> /api/components -> app.py -> database.py -> PostgreSQL

There is no hardcoded component array, no populate_db.py dependency, no populate_components.py dependency, and no localStorage fallback for saved builds.

Files:
- assembly_pc_dynamic.html: simulator frontend
- app.py: Flask API that queries your exact PostgreSQL schema
- database.py: PostgreSQL connection only
- schema.sql: your exact schema plus sample rows
- requirements.txt: Python packages
- .env.example: copy to .env and edit your database credentials

Setup:
1. Put these files in your backend folder.
2. Copy .env.example to .env.
3. Edit .env:
   DB_NAME=your actual database name
   DB_PASSWORD=your actual PostgreSQL password
4. Install packages:
   pip install -r requirements.txt
5. Run:
   python app.py
6. Open:
   http://127.0.0.1:5000/simulator

Test endpoints:
- http://127.0.0.1:5000/api/db-check
- http://127.0.0.1:5000/api/components

If /api/components shows Intel Core i5-12400, Intel Core i5-12400F, and AMD Ryzen 5 5600, then the frontend will show those same rows.
