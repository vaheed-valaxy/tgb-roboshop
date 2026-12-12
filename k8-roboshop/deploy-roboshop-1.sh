#!/bin/bash

kubectl apply -f 01-namespace.yaml

for SERVICE in mongodb mysql redis rabbitmq user cart catalogue payment shipping frontend
do
  kubectl apply -f "$SERVICE/manifest-1.yaml"
done
