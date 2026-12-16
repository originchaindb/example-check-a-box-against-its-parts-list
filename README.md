# Check a box against its parts list

**Furniture assembly** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3106) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#check-a-box-against-its-parts-list)

**Which kit needs an extra leg?** A warehouse finds one box with spare parts and another with missing pieces. Combining the boxes on a report could hide the problem.

Hold a packing slip beside each box. Compare the contents of that box with its own promise.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-check-a-box-against-its-parts-list.git
cd example-check-a-box-against-its-parts-list
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | listed | packed |
| --- | --- | --- |
| Stool | 4 | 3 |
| Chair | 4 | 4 |
| Desk | 4 | 6 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.kits` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, packed - listed AS balance
FROM unishop.kits
ORDER BY id;
```

Look at the signed balance. A negative value means something is missing. A positive value means spare parts.

### 2. Answer the question

```sql
SELECT id, listed - packed AS shortage
FROM unishop.kits
WHERE packed < listed;
```

Keep shortages and reverse the subtraction to report how many parts to add. Stool needs one leg.

```json
[
  {
    "id": "Stool",
    "shortage": 1
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

The desk has two extras. Check they fit before assuming one could solve the stool problem.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
