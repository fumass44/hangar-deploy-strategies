#!/bin/bash  
ACTION=$1 
case $ACTION in  
    "list")  
        git tag -l --sort=-version:refname | head -10 
        ;;      
    "show")  
        git show "$2" --no-patch 
        ;; 
    "rollback-info")  
        echo "Tags para rollback imediato:" 
        git tag -l --sort=-version:refname | head -5  
        echo "Comando: git checkout "  
        ;;  
    *) 
        echo "Uso: $0 "  
        ;;  
esac