#!/bin/bash

NAMESPACE="default"

echo "Creating ServiceAccounts..."

kubectl create serviceaccount cluster-reader-user -n $NAMESPACE
kubectl create serviceaccount cluster-devops-user -n $NAMESPACE
kubectl create serviceaccount cluster-secret-user -n $NAMESPACE
kubectl create serviceaccount cluster-admin-privileged-user -n $NAMESPACE

echo "Testing RBAC for ClusterRoles..."

echo ""
echo "1) functional-engineer (cluster-reader)"
kubectl auth can-i get pods --as=functional-engineer
kubectl auth can-i list services --as=functional-engineer
kubectl auth can-i create pods --as=functional-engineer

echo ""
echo "2) functional-devops (cluster-devops)"
kubectl auth can-i create pods --as=functional-devops
kubectl auth can-i delete services --as=functional-devops
kubectl auth can-i get pods --as=functional-devops

echo ""
echo "3) functional-developer (cluster-secret-user)"
kubectl auth can-i get secrets --as=functional-developer
kubectl auth can-i delete secrets --as=functional-developer

echo ""
echo "4) cluster-admin-priviliged (cluster-admin-privileged)"
kubectl auth can-i '*' '*' --as=cluster-admin-priviliged

echo ""
echo "Done."

sleep 30