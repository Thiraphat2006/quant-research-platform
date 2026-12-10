.PHONY: sync fmt lint check test clean run

# ตั้งค่าให้ __pycache__ มารวมที่ .cache/pycache ทุกครั้งที่รันผ่าน make
export PYTHONPYCACHEPREFIX := $(CURDIR)/.cache/pycache

# ซิงค์แพ็กเกจทั้งหมด
sync:
	uv sync

# จัดหน้าตาโค้ด + แก้ไขโค้ดอัตโนมัติ (Format & Auto-fix)
fmt:
	uv run ruff check --fix .
	uv run ruff format .

# ตรวจ Syntax และ Type Hints (Linter & Type Check)
lint:
	uv run ruff check .
	uv run mypy src

# รันทุกอย่างพร้อมกันก่อน Push โค้ดขึ้น Git
check: fmt lint test

# รัน Unit Test และเช็ก Coverage
test:
	uv run pytest

# ล้างโฟลเดอร์ Cache ทั้งหมดในโปรเจกต์
clean:
	uv run python -c "import shutil; shutil.rmtree('.cache', ignore_errors=True)"

# รันโปรแกรมหลัก (เปลี่ยนชื่อคำสั่งตาม [project.scripts] ของคุณ)
run:
	uv run qrp
