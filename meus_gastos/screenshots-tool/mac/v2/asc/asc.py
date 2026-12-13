import sys
sys.path.insert(0, "/Users/joaoflores/Documents/GambitStudio/_GambitStudio/scripts/asc")
import api_client as A
def get(p): return A.request("GET", p)
