from flask import Flask, jsonify, request 
import os, time, random 
from datetime import datetime  

app = Flask(__name__) 

VERSION = os.getenv('APP_VERSION', '1.0.0') 
DEPLOYMENT_STRATEGY = os.getenv('DEPLOYMENT_STRATEGY', 'standard') 
INSTANCE_ID = os.getenv('INSTANCE_ID', f'instance-{random.randint(1000, 9999)}') 

@app.route('/') 
def home():  
    return jsonify({  
        "message": f"✈️ Aeronave {VERSION} em voo!", 
        "version": VERSION,  
        "deployment_strategy": DEPLOYMENT_STRATEGY, 
        "instance_id": INSTANCE_ID,  
        "timestamp": datetime.now().isoformat(),  
        "status": "operational"  
    })  

@app.route('/health')  
def health_check():  
    # Simula um bug na versão 2.1.0 para forçar um Rollback
    if VERSION == "2.1.0" and random.random() < 0.3:  
        return jsonify({"status": "unhealthy", "error": "Simulated bug in v2.1.0"}), 500      

    return jsonify({"status": "healthy", "version": VERSION})  

if __name__ == '__main__':  
    app.run(host='0.0.0.0', port=int(os.getenv('PORT', 5000)), debug=False)