docker build -t agarlapati/multi-client:latest -t agarlapati/multi-client:$SHA -f ./client/Dockerfile ./client
docker build -t agarlapati/multi-server:latest -t agarlapati/multi-server:$SHA -f ./server/Dockerfile ./server
docker build -t agarlapati/multi-worker:latest -t agarlapati/multi-worker:$SHA -f ./worker/Dockerfile ./worker

docker push agarlapati/multi-client:latest
docker push agarlapati/multi-server:latest
docker push agarlapati/multi-worker:latest

docker push agarlapati/multi-client:$SHA
docker push agarlapati/multi-server:$SHA
docker push agarlapati/multi-worker:$SHA

kubectl apply -f k8s
kubectl set image deployments/server-deployment server=agarlapati/multi-server:$SHA
kubectl set image deployments/client-deployment client=agarlapati/multi-client:$SHA
kubectl set image deployments/worker-deployment worker=agarlapati/multi-worker:$SHA