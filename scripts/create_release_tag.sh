#!/bin/bash  
set -e 
VERSION=$1  
DESCRIPTION=$2  

if [ -z "$VERSION" ] || [ -z "$DESCRIPTION" ]; then  
    echo "Uso: $0  "  
    exit 1  
fi  

COMMIT_HASH=$(git rev-parse HEAD) 
AUTHOR=$(git log -1 --pretty=%an)  
DATE=$(date -u +"%Y-%m-%dT%H:%M:%SZ") 
 
TAG_MESSAGE="Release $VERSION  
Descrição: $DESCRIPTION 
- Commit: $COMMIT_HASH  
- Autor: $AUTHOR  
- Data: $DATE  
- Certificação de Voo: Pronto para deploy."
 
git tag -a "$VERSION" -m "$TAG_MESSAGE" 
echo "Tag $VERSION criada! Para enviar: git push origin $VERSION"  
git show "$VERSION" --no-patch