import json

# Load run_results.json
with open('target/run_results.json') as f:
    run_results = json.load(f)

print(f"DBT Version: {run_results['metadata']['dbt_version']}")
print(f"Run at: {run_results['metadata']['generated_at']}")
print(f"Total time: {run_results['elapsed_time']:.2f} seconds")
print(f"\n{'─'*60}")
print(f"{'Resource':<45} {'Status':<10} {'Time'}")
print(f"{'─'*60}")

models = []
tests = []

for result in run_results['results']:
    unique_id = result['unique_id']
    resource_type = unique_id.split('.')[0]
    name = unique_id.split('.')[-1]
    status = result['status']
    exec_time = result['execution_time']

    if resource_type == 'model':
        models.append((name, status, exec_time))
    elif resource_type == 'test':
        tests.append((name, status, exec_time))

print(f"\n📦 MODELS ({len(models)})")
for name, status, exec_time in sorted(models, key=lambda x: x[2], reverse=True):
    print(f"  {name:<43} {status:<10} {exec_time:.2f}s")

print(f"\n✅ TESTS ({len(tests)})")
for name, status, exec_time in sorted(tests, key=lambda x: x[2], reverse=True):
    print(f"  {name:<43} {status:<10} {exec_time:.2f}s")

print(f"\n{'─'*60}")

# slowest model
slowest = max(models, key=lambda x: x[2])
print(f"🐢 Slowest model: {slowest[0]} ({slowest[2]:.2f}s)")

# fastest model  
fastest = min(models, key=lambda x: x[2])
print(f"⚡ Fastest model: {fastest[0]} ({fastest[2]:.2f}s)")