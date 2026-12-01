sudo swapoff -a
cat <<EOF | sudo tee /etc/modules-load.d/k8s.conf
overlay
br_netfilter
EOF

sudo modprobe overlay
sudo modprobe br_netfilter
cat <<EOF | sudo tee /etc/modules-load.d/k8s.conf
overlay
br_netfilter
EOF

sudo modprobe overlay
sudo modprobe br_netfilter
cat <<EOF | sudo tee /etc/sysctl.d/k8s.conf
net.bridge.bridge-nf-call-iptables  = 1
net.bridge.bridge-nf-call-ip6tables = 1
net.ipv4.ip_forward                 = 1
EOF

sudo sysctl --system
lsmod | grep br_netfilter
lsmod | grep overlay
sudo apt-get update
sudo apt-get install -y ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo \"$VERSION_CODENAME\") stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update
sudo apt-get install -y containerd.io
containerd config default | sed -e 's/SystemdCgroup = false/SystemdCgroup = true/' -e 's/sandbox_image = "registry.k8s.io\/pause:3.6"/sandbox_image = "registry.k8s.io\/pause:3.9"/' | sudo tee /etc/containerd/config.toml
sudo systemctl restart containerd
sudo systemctl status containerd
sudo apt-get update
sudo apt-get install -y apt-transport-https ca-certificates curl gpg
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.29/deb/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
echo 'deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.29/deb/ /' | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sudo apt-get install -y kubelet kubeadm kubectl
sudo apt-mark hold kubelet kubeadm kubectl
sudo kubeadm init
mkdir -p "$HOME"/.kube
sudo cp -i /etc/kubernetes/admin.conf "$HOME"/.kube/config
sudo chown "$(id -u)":"$(id -g)" "$HOME"/.kube/config
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.26.0/manifests/calico.yaml
kubeadm token create --print-join-command
kubectl get nodes
kubectl grt nodes
get
kubectl get nodes
history
kubectl get ns
vim namespsce.yml
kubectl apply -f namespace.yml
kubectl apply -f namespsce.yml
sudo rm -rf *
clear
vim namespace.yml
kubectl ns apply -f namespace.yml
kubectl apply -f namespace.yml
vim namespace.yml
kubectl apply -f namespace.yml
vim namespace.yml
kubectl apply -f namespace.yml
vim namespace.yml
kubectl apply -f namespace.yml
vim namespace.yml
kubectl apply -f namespace.yml
vim namespace.yml
kubectl apply -f namespace.yml
vim namespace.yml
kubectl apply -f namespace.yml
kubectl get ns 
kubectl delete -f namespace
kubectl delete -f namespace.yml
kubectl get ns 
kubectl get pods
kubectl get pods -n test-ns
vim pod.yml
kubectl apply -f namespace.yml
vim pod.yml
kubectl apply -f pod.yml
kubectl get nodes -n test-ns
kubectl get pod -n test-ns
kubectl describe -n test-ns pod mynginx-ppod
kubectl describe -n test-ns pod nginx-ppod
vim pod.yml
kubectl describe -n test-ns pod nginx-pod
kubectl describe -n test-ns pod mynginx-pod
kubectl logs -n test-ns nginx-pod
ls
history
kubectl vim repilcaset.yml
kubectl get ns
vim repilcaset.yml
vim namespace.yml
vim repilcaset.yml
kubectl create namespace:nginx-ns
kubectl create namespace nginx-ns
kubectl get ns
vim repilcaset.yml
apply -f replicaset.yml
kubectl apply -f replicaset.yml
kubectl apply -f repilcaset.yml 
vim repilcaset.yml
kubectl apply -f repilcaset.yml
kubectl get pods -n nginx-ns
kubectl apply -f repilcaset.yml
kubectl get pods -n nginx-ns
kubectl delete pod <pod-name-1> <pod-name-2> <pod-name-3> -n nginx-ns
kubectl get pods -n nginx-ns
kubectl scale replicaset nginx-rs --replicas=30 -n nginx-ns
kubectl get replicaset nginx-rs -n nginx-ns
kubectl get pod -n nginx-ns
kubectl scale replicaset nginx-rs --replicas 5 -n nginx-ns
kubectl get pod -n nginx-ns
kubectldelete nginx-rs-k8pnj nginx-rs-qj8rx
kubectldelete nginx-rs-k8pnj nginx-rs-qj8rx nginx-ns
kubectldelete rs nginx-rs-k8pnj nginx-rs-qj8rx nginx-ns
kubectl delete rs repilcaset.yml
kubectl delete rs nginx-rs -n repilcaset.yml
ls
kubectl create ns thursday-ns
vim deployment.yaml
kubectl apply -f deployment.yml
kubectl apply -f deployment.yaml
kubectl scale deployment/nginx-deployment --replicas=30 -n thursday-ns
kubectl get pods -n thursday-ns
kubectl scale deployment/nginx-deployment --replicas=10 -n thursday-ns
kubectl get pods -n thursday-ns
vim deployment.yaml
kubectl get image deployment kubectl scale deployment/nginx-deployment --replicas=30 -n thursday-ns nginx-container=new image -n thursday-ns
kubectl set image deployment/nginx-deployment nginx-container=nginx:alpine -n thursday-ns
kubectl describe nginx-deployment-5ccdc5f64c-kjdkh
kubectl describe nginx-deployment-5ccdc5f64c-kjdkh thursday-ns
kubectl describe deployment nginx-deployment -n thursday-ns
kubectl rollout undo deployment nginx-deployment -n thursday-ns
kubectl describe deployment nginx-deployment -n thursday-ns
kubectl get pods -n thursday-ns
kubectl delete -n thursday-ns nginx-deployment-5ccdc5f64c-4wdh9
vim deployment.yaml
kubectl delete pods nginx-deployment -n thursday-ns nginx-deployment-5ccdc5f64c-4wdh9
kubectl get pods -n thursday-ns
t5yuhl;'/
kubectl get pods -n thursday-ns
ls
kubectl create ns development
vim pod.yml
kubectl apply -f pod.yml
kubectl grt popds
kubectl get pods
kubectl get pods pod.yml
kubectl get pods development
kubectl getnodes
kubectl get nodes
kubectl get pods -n development\
kubectl get pods -n development
vim wed-rs.yml
kubectl apply -f web-rs.yml
kubectl apply -f wed-rs.yml
kubectl get pods -n wed-rs.yml
kubectl get pod
kubectl delete web-rs-7g5fd 
kubectl delete [ web-rs.yml web-rs-7g5fd 
kubectl delete pod web-rs-7g5fd 
kubectl get pod
ls
vim web-deployment
vim web-deployment.yml
kubectl scale deployment web-deployment --replicas 5
kubectl apply -f web-deployment
kubectl apply -f web-deployment.yml

kubectl get deployment
vim web-deployment.yml
kubectl apply -f web-deployment.yml
kubectl scale deployment web-deployment --replicas 5
kubectl get pod
kubectl scale deployment web-deployment --replicas 2
kubectl get pod
vim app-deployment.yml
kubectl set image deployment app-deployment container nginx=nginx1.27 
vim app-deployment.yml
kubectl apply -f app-deployment.yml
kubectl set image deployment app-deployment container nginx=nginx1.27 
kubectl set image deployment app-deployment nginx=nginx1.27 
kubectl rollout status deployment/app-deployment
kubectl rollout status deployment app-deployment
kubectl rollout history deployment app-deployment 
kubectl get deployment app-deployment -o wide
vim test-deployment.yml
kubectl apply -f test-deployment.yml
kubectl set image deployment test-deployment nginx=nginx27
kubectl set image deployment test-deployment nginx=nginx1.27
kubectl set image deployment test-deployment nginx=nginx1.28
kubectl rollout undo deployment test-deployment 
kubectl get deployment test-deployment -o wide
kubectl create deployment history-deployment --image=nginx:1.26
kubectl set image deployment history-deployment nginx=nginx1.27
kubectl rollout history deployment /history-deployment
kubectl create ns testiung
kubectl create deployment test-app  --image=nginx --replicas 3 -n testing
kubectl create deployment test-app  --image=nginx --replicas=3 -n testing
kubectl create deployment test-app  --image=nginx --replicas=3 -n testiung
kubctl get pod -n testiung
kubectl get pod -n testiung
kubectl scale deployment test-app --replicas 4 -n testiung
kubectl get pod -n testiung
kubectl created ns production
kubectl create ns production
kubectl create deployment frontend --image=nginx:1.26 --replicas 3 -n production
kubectl get pod -n production
kubectl set image deployment/frontend  nginx=nginx1.27 -n production
kubectl rollout undo deployment/frontend -n production
kubectl get pod -n production
ls
rm -rf 
ls
rm -rf *
ls
clear
kubectl create ns development
kubectl get ns
kubectl delete ns testiung
kubectl get ns
ls
kubectl get nodes
kubectl get pods
vim daemonset.yml
kubectl apply -f daemonset.yml 
kubectl get ds -n kube-system
kubectl ge
kubectl get pods -n kube-system -o wide | grep prometheus-ds
vim daemonset.yml
kubectl apply -f daemonset.yml 
vim daemonset.yml
kubectl apply -f daemonset.yml 
vim daemonset.yml
kubectl apply -f daemonset.yml 
kubectl get ds -n kube-system
kubectl get pods -n kube-system -o wide | grep prometheus-ds
kubectl get pods -n kube-system -o wide 
ls
kubectl create ns zoople-ns
vim confimap.yml
kubectl apply -f confimap.yml
vim confimap.yml
kubectl apply -f confimap.yml
rm rf 
vim confimap.yml
vim config.yml
kubectl apply -f configmap.yml
kubectl apply -f config.yml
kubectl grt cm -n zoople-ns
kubectl get cm -n zoople-ns
kubectl describe cm nginx-cm zoople-ns
kubectl describe cm nginx-cm -n zoople-ns
vim deployment.yml
ls
kubectl apply -f configmap.yml
kubectl apply -f config.yml
vim
kubectl apply -f configmap.yml
kubectl apply -f config.yml
kubectl describe cm nginx-cm -n zoople-ns
vim config.yml
vim deployment.yml
kubectl apply -f deployment.yml 
vim deployment.yml
kubectl apply -f deployment.yml 
vim deployment.yml
kubectl apply -f deployment.yml 
kubectl exec -it deployment/nginx-deployment -n zoople-ns
kubectl exec -it deployments/nginx-deployment -n zoople-ns
kubectl exec -it deployment/nginx-deployment -n zoople-ns -- bash
vim deployment.yml
ls
kubectl delete -f configmap.yml
rm -rf configmap.yml
ls
vim config.yml
vim deployment.yml
kubectl apply -f config.yml
kubectl apply -f deployment.yml 
vim deployment.yml
kubectl apply -f deployment.yml 
kubectl exec -it deployment/nginx-deployment -n zoople-ns -- bash
ls
kubectl get ns
kubectl create ns service-ns
vim deployment.yml
vim service.yml
kubectl apply -f deployment.yml 
kubectl apply -f service.yml 
kubectl get pods -n service-ns 
kubectl get endpoints -n service-ns 
curl 13.204.63.163:30001
ls
vim deployment.yml
vim nginx-deployment.yml
kubectl create ns ingress-ns
kubectl apply -f nginx-deployment
kubectl apply -f nginx-deployment.yml
vim nginx-deployment.yml
kubectl apply -f nginx-deployment.yml
vim nginx-deployment.yml
kubectl apply -f nginx-deployment.yml
vim nginx-deployment.yml
kubectl apply -f nginx-deployment.yml
vim nginx-deployment.yml
kubectl apply -f nginx-deployment.yml
vim nginx-deployment.yml
kubectl apply -f nginx-deployment.yml
vim nginx-deployment.yml
kubectl apply -f nginx-deployment.yml
cp nginx-deployment apache-deployment.yml
cp nginx-deployment.yml apache-deployment.yml
vim apache.yml
a
apache-deployment.yml
vim apache-deployment.yml
kubectl apply -f nginx-deployment -f apache-deployment.yml
kubectl apply -f nginx-deployment.yml -f apache-deployment.yml
vim apache-deployment.yml 
kubectl apply -f nginx-deployment.yml -f apache-deployment.yml
vim apache-deployment.yml 
kubectl apply -f nginx-deployment.yml -f apache-deployment.yml
kubectl get ing -n ingress-ns
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.15.1/deploy/static/provider/baremetal/deploy.yaml
vim ingress.yml
kubectl apply -f ingress.yml 
kubectl get ing -n ingress-ns
kubectl get svc -n ingress-ns
vim ingress.yml
kubectl apply -f ingress.yml 
kubectl get ing -n ingress-ns
kubectl delete ing -n nginx-apache-ingress
kubectl get ing -n ingress-ns
kubectl get svc -n ingress-ns
kubectl get svc -n ingress-nginx
kubectl delete ing nginx-apache-ingrss -n ingress-ns
kubectl delete ingress nginx-apache-ingrss -n ingress-ns
kubectl delete ingress nginx-apache-ingress -n ingress-ns
kubectl get ing -n ingress-ns
kubectl get svc -n ingress-nginx
vim apache-deployment.yml 
kubectl apply -f ingress.yml
vim ingress.yml
kubectl get ns
vim ingress.yml
kubectl delete -n ingress-ns multi-app-ingres
kubectl delete -n ingress-ns multi-app-ingress
vim ingress.yml
kubectl delete -n ingress-ns multi-app-ingress

vim ingress.yml
vim apache-deployment.yml 
kubectl apply -f apache-deployment.yml 
kubectl delete -n ingress-ns multi-app-ingres
kubectl get svc -n ingress-nginx
vim nginx-deployment.yml 
kubectlm apply -f nginx-deployment.yml 
kubectl apply -f nginx-deployment.yml 
vim nginx-deployment.yml 
kubectl get pods -n ingress-ns
kubectl get svc -n ingress-ns
vim apache-deployment.yml 
kubectl apply -f apache-deployment.yml 
kubectl get svc -n ingress-ns
vim ingress.yml 
kubectl apply -f ingress.yml 
kubectl get ing -n ingress-ns
vim ingress.yml 
kubectl apply -f ingress.yml 
kubectl get ing -n ingress-ns
kubectl get svc -n ingress-nginx 
kubectl get pods -n ingress-ns
kubectl delete -n ingress-ns ingress multi-app-ingress 
vim ingress.yml 
kubectl apply -f ingress.yml 
kubectl get ing -n ingress-ns
kubectl get svc -n ingress-nginx 
kubectl apply -f nginx-deployment.yml -f apache-deployment.yml 
vim nginx-deployment.yml 
vim ingress.yml 
kubectl delete ns ingress-ns
kubectl get ns
kubectl delete ns --all --wait=false
kubectl get ns
kubectl delete -f https://raw.githubusercontent.com/kubernates/ingress-nginx/controller-v1.15.1/deploy/static/provider/barmetal/deploy.yaml
kubectl delete apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.15.1/deploy/static/provider/cloud/deploy.yaml 
clear
kubectl create ns ingress-ns
vim nginx-deployment.yml
kubectl apply -f nginx-deployment.yml 
vim nginx-service.yml
vim service.yml
vim nginx-deployment.yml
rm apache.yml
ls
rm config.yml
vim deployment.yml 
vim nginx-service.yml 
rm nginx-service.yml 
ls
vim apache-deployment.yml 
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.15.1/deploy/static/provider/cloud/deploy.yaml
kubectl apply -f nginx-deployment.yml -f apache-deployment.yml 
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.15.1/deploy/static/provider/cloud/deploy.yaml
kubectl apply -f ingress.yml 
vim nginx-deployment.yml 
kubectl apply -f nginx-deployment.yml 
kubectl get ns
kubectl get ing -n ingress-ns
kubectl delete -n ingress-ns ingress multi-app-ingress 
kubectl get pods -n ingress-ns
kubectl delete nginx-deployment-77d6954c49-w46bg -n ingress-ns
kubectl delete all --all -n ingress-ns
kubectl get pods -n ingress-ns
kubectl get ns
kubectl apply -f nginx-deployment.yml -f apache-deployment.yml 
kubectl get pods -n ingress-ns
kubectl get ing -n ingress-ns
kubectl apply -f ingress.yml 
kubectl get ing -n ingress-ns
vim ingress.yml 
kubectl get ing -n ingress-ns
kubectl edit ingress multi-service-ingress -n ingress-ns
vim ingress.yml 
kubectl apply -f ingress.yml 
kubectl get ing -n ingress-ns
kubectl apply -f ingress.yml 
kubectl get ing -n ingress-ns
kubectl create ns secret-ns
vim secret.yml
echo -n pass9096 | base64
vim secret.yml
kubectl apply -f secret.yml 
kubectl get -n secret-ns 
kubectl get ns -n secret-ns 
kubectl get secret.yml
kubectl get secret-ns
kubectl get secrets -n secret-ns 
vim deployment.yml 
kubectl apply -f deployment.yml 
vim deployment.yml 
kubectl apply -f deployment.yml 
vim deployment.yml 
kubectl apply -f deployment.yml 
kubectl exec -it -n secret-ns deploymens/nginx-deployment --bash
kubectl exec -it -n secret-ns deploymens/nginx-deployment -- bash
kubectl exec -it -n secret-ns deployments/nginx-deployment -- bash
vim deployment.yml 
kubectl apply -f deployment.yml 
vim deployment.yml 
kubectl apply -f deployment.yml 
vim deployment.yml 
kubectl apply -f deployment.yml 
vim deployment.yml 
kubectl get deployment -n secret-ns
kubectl exec -it -n secret-ns deployments/nginx-deployment -- bash
vim deployment.yml 
kubectl apply -f deployment.yml 
kubectl exec -it -n secret-ns deployments/nginx-deployment -- bash
ls
kubectl get pods
kubectl delete pods --all
kubectl get pods
kubectl get deployments
kubectl scale deployment --all --replicas=0
kubectl get pods
kubectl delete pods --all
kubectl get pods
clear
vim pv.yml
kubectl apply -f pv.yml
vim pv.yml
kubectl apply -f pv.yml
vim pv.yml
kubectl apply -f pv.yml
kubectl get pv
vim pvc.yml
kubectl apply -f pvc.yml
kubectl create ns nginx-ns
kubectl apply -f pvc.yml
kubectl get pv
kubectl get pvc -n nginx-ns 
vim pod.yml
kubectl apply -f pod.yml
kubectl get pods -n nginx-ns 
kubectl exec -it nginx -n  nginx-ns 
kubectl exec -it nginx -n nginx-ns 
kubectl exec -it nginx -n  nginx-ns -- bash
kubectl delete -f pod.yml
kubectl get pods -n nginx-ns 
kubectl apply -f pod.yml
kubectl get pods -n nginx-ns 
kubectl exec -it nginx -n  nginx-ns -- bash
ls
vim pv.ym,l
vim pv.yml
kubectl apply -f pv.yml
kubectl get pv
vim pvc.yml
vim pv.yml
cp pv.yml pv.yml2
cp pv.yml pv1.yml
rm pv.yml2
cp pv.yml pv.yml
cp pv.yml pv2.yml
vim pv1.yml
kubectl apply -f pv1.yml
kubectl get pv
vim pv2.yml
kubectl apply -f pv2.yml
vim pv2.yml
kubectl apply -f pv2.yml
vim stateful.yml
rm stateful.yml
vim mysql-sts.yml
vim pv2.yml
vim mysql-sts.yml
kubectl applym -f mysql-sts.yml
kubectl apply -f mysql-sts.yml
vim mysql-sts.yml
kubectl create ns state-ns
kubectl apply -f mysql-sts.yml
kubectl get pods
kubectl get pods -n state-ns 
kubectl get pv 
kubectl get sts -n state-ns 
vim pv.yml
kubectl delete pod mysql-sts-0 -n state-ns
kubectl get sts -n state-ns 
kubectl get pv 
kubectl get pvc -n state-ns 
vim mysql-sts.yml
kubectl delete mysql-sts.yml
kubectl delete - n state-ns mysql-sts.yml
kubectl delete -n state-ns mysql-sts.yml
ls
kubectl delete - n state-ns mysql-sts-1
kubectl delete -n state-ns mysql-sts-1
kubectl delete pod -n state-ns mysql-sts-1
kubectl pod -n state-ns mysql-sts-1
kubectl pod -n state-ns mysql-sts
kubectl get pod -n state-ns mysql-sts
kubectl get pod -n state-ns 
kubectl delete pod -n state-ns mysql-sts-2
kubectl get pod -n state-ns 
vim mysql-sts.yml 
kubectl get pod -n state-ns 
kubectl delete pod -n state-ns mysql-sts-2
kubectl get pod -n state-ns mysql-sts
kubectl get pod -n state-ns 
kubectl get pv
kubectl delete pod -n state-ns mysql-sts-0
kubectl get pod -n state-ns 
mkdir wedsnday-ns
cd wedsnday-ns/
vim pv.yml
cd ..
cat vim pv.yml
cd wedsnday-ns/
vim pv.yml
kubectl apply -f pv.yml 
kubectl get pv
cd ..
mv wedsnday-ns statefulset
ls
cd statefulset/
kubectl get pv
vim statefulset.yml
kubectl create ns sts-ns
vim statefulset.yml

kugectl get pv
kubectl get pv
kubectl get pods -n sts-ns
cat statefulset.yml 
kubectl create ns sts-ns
kubectl get pods -n sts-ns
vim statefulset.yml
kubectl apply -f statefulset.yml 
vim statefulset.yml
kubectl apply -f statefulset.yml 
kubectl get pods -n sts-ns
vim statefulset.yml
kubectl apply -f statefulset.yml 
vim statefulset.yml
kubectl apply -f statefulset.yml 
kubectl get pods -n sts-ns
vim statefulset.yml
kubectl apply -f statefulset.yml 
vim statefulset.yml
kubectl apply -f statefulset.yml 
kubectl get pods -n sts-ns 
vim statefulset.yml
kubectl get pods -n sts-ns 
kubetl get nodes
kubcetl get nodes 
kubectl get nodes
kubectl delete node ip-172-31-0-211    NotReady   <none>          26d   v1.29.15
kubectl delete node ip-172-31-0-211
kubectl get nodes
vim pv.yml 
kubectl apply -f pv.yml 
vim pv.yml 
kubectl get nodes
vim pv.yml 
cd statefulset/
ls
vim pv.yml
kubectl apply -f pv.yml 
kubectl get pv
vim pv.yml
kubectl delete pv pv2
kubectl apply -f pv.yml 
kubectl get pvc -A
kubectl describe pvc -n sts-ns
kubectl get storageclass
HELM_BUILDKITE_APT_KEY_ID="DDF78C3E6EBB2D2CC223C95C62BA89D07698DBC6"
sudo apt-get install curl gpg --yes
curl -fsSL https://packages.buildkite.com/helm-linux/helm-debian/gpgkey > "${TMPDIR:-/tmp}/helm.asc"
# Ensure that the key ID matches to prevent a repository compromise from establishing an attacker controlled key
if [ "$(gpg --import --import-options=show-only --with-colons "${TMPDIR:-/tmp}/helm.asc" \
        | awk -F: '$1 == "fpr" {print $10}' | head -n 1)" != "${HELM_BUILDKITE_APT_KEY_ID}" ]; then     echo "ERROR: Unexpected Helm APT key ID: potential key compromise";     exit 1; fi
# Remove configuration left by earlier versions of these instructions
sudo rm -f /etc/apt/sources.list.d/helm-stable-debian.list /usr/share/keyrings/helm.gpg
sudo install -m 0644 -Dt /etc/apt/keyrings/ "${TMPDIR:-/tmp}/helm.asc"
sudo tee /etc/apt/sources.list.d/helm-stable-debian.sources > /dev/null <<EOF
Types: deb
URIs: https://packages.buildkite.com/helm-linux/helm-debian/any/
Suites: any
Components: main
Signed-By: /etc/apt/keyrings/helm.asc
EOF

sudo apt-get update
sudo apt-get install helm
helm install my-nginx bitnami/nginx~
helm install my-nginx bitnami/nginx
kubectl get pods
kubectl get deployments
helm list
kubectl get services
kubectl edit svc my-nginx
kubectl get svc
kubectl edit svc my-nginx 
kubectl get svc
kubectl uninstall my-nginx
helm  uninstall my-nginx
kubectl get svc
helm list
helm install my-nginx bitnami --set service.type=NodePort
helm install my-nginx bitnami/nginx --set service.type=NodePort
helm list
helm create new-app
ls
cd new-app/
ls
vim values.yaml 
helm list
ls
vim values.yaml 
helm upgrade
helm install new-app
helm vim upgrade new-app .
helm upgrade new-app .
helm install new-app .
helm upgrade new-app .
ls
helm list
ls
clear
mkdir ecommerce-app
cd ecommerce-app/
ls
cd ..
ls
cd ecommerce-app/
mkdir base overlays
ls
cd base/
ls
vim deployment.yml
vim service.yml
vim kustomization.yaml
lds
ls
kubectl kustomize base
cd ..
kubectl kustomize base
cd base/
kubectl apply -k base
cd ..
kubectl apply -k base
kubectl apply -k .
kubectl kuztomize .
kubectl apply -k .
vim kustomization.yml
kubectl apply -k .
rm -rf *
ls
cd/
cd~
cd ~
pwd
cd ..
cd/
cd /
pwd
cd ubuntu
cd ..
pwd
cd ubuntu
cd /home/ubuntu/
pwd
rm -rf *
ls
mkdir ecommerce-app
cd ecommerce-app/
mkdir base overlays
ls
kubectl create ns rolling
vim deployment.yml
kubectl apply -f deployment.yml 
kubectl get pods -n rolling 
vim deployment.yml
kubectl apply -f deployment.yml 
kubectl get pods -n rolling 
vim deployment.yml
kubectl get pods -A
kubectl create ns bg-ns
vim blue-deployments.yml
vim blue-deployment.yml
kubectl apply -f blue- deployment.yml 
kubectl apply -f blue-deployment.yml 
kubectl get pods -n bg-ns 
vim service.yml
kubectl apply -f service.yml 
kubectl get svc -n bg-ns 
vim service.yml
kubectl apply -f service.yml 
vim service.yml
kubectl apply -f service.yml 
kubectl get svc -n bg-ns 
vim service.yml
kubectl get deployment -n bg-0ns
kubectl get deployment -n bg-ns
cp blue-deployment.yml green-deployment.yml
vim green-deployment.yml 
kubectl apply -f green-deployment.yml 
kubectl get deployment -n bg-ns
curl 10.107.99.138
vim service.yml 
kubectl apply -f service.yml 

kubectl get pods -n bg-ns 
kubectl get svc -n bg-ns 
curl 10.103.233.152
vim service.yml 
kubectl apply -f service.yml 
kubectl get svc -n bg-ns 
curl 10.103.233.152
ls
kubectl create ns canary-ns
vim stabke-
ls
vim stable-deployment.yml
kubectl apply -f stable-deployment.yml 
kubectl get deployment -n canary-ns 
vim service.yml
kubectl apply -f service.yml 
vim canary-deployment
vim canary-deployment.yml
kubectl apply -f canary-deployment.yml 
kubectl get svc -n canary-ns 
vim stable-deployment.yml
kubectl apply -f stable-deployment.yml 
vim canary-deployment.yml
kubectl get svc -n canary-ns 
kubectl get deployment -n canary-ns 
vim canary-deployment.yml
kubectl apply -f canary-deployment.yml 
kubectl get deployment -n canary-ns 
ls
kubectl get nodes
kubectl get nodes -a
kubectl get nodes -A
cat ingress
grep ingress
grep ingress-nginx
kubectl cluster-info
kubectl get ns
kubectl get pods
kubectl get pods -n ingress-ns
kubectl get pods -n ingress-nginx
clear
kubect; create ns web-ns
clear
kubectl create ns web-task
vim nginx-deployment.yml
kubectl apply -f nginx-deployment.yml 
kubectl get deployments -n nginx-ns 
kubectl get deployments -n nginx-deployment.yml
clear
kubectl delete ns web-task 
rm nginx-deployment.yml 
clear
kubectl create ns web-task
vim  nginx-deployment.yml
kubectl apply -f nginx-deployment.yml 
kubectl get deployments -n web-task 
kubectl create deployment apache-deployment --image=httpd --replicas=3 -n web-task
kubectl get deployments.apps 
kubectl get deployments.apps -n web-task 
kubectl get deployment -n web-task 
vim  nginx-deployment.yml
kubectl apply -f nginx-deployment.yml 
vim  nginx-deployment.yml
kubectl apply -f nginx-deployment.yml 
vim  nginx-deployment.yml
kubectl apply -f nginx-deployment.yml 
kubectl expose deployment nginx-deployment --name=nginx-service --type=NodePort --port=80 --target-port=80 -n web-task
kubectl get svc -n web-task 
vim ingress.yml
kubectl apply -f ingress.yml 
kubectl get ingress -n web-task 
kubectl get pods -n web-task 
kubectl get svc -n web-task 
kubectl get endpointds -n web-task 
kubectl get endpoints -n web-task 
kubectl create ns mysql-task
vim mysql.yml
mkdir task
cd task/
vim mysql.yml
cd ..
rm -d task
rm mysql.yml
sodo rm mysql.yml
ls
mkdir -p /mnt/mysql/data1
sudo mkdir -p /mnt/mysql/data1
sudo mkdir -p /mnt/mysql/data2
sudo mkdir -p /mnt/mysql/data23
sudo mkdir -p /mnt/mysql/data3
sudo rm -d /mnt/mysql/data23
sudo chmod -R 777 /mnt/mysql
ls -l
ls -l /mnt/mysql/
vim mysql.yml
kubectl apply -f mysql.yml 
kubectl get pv
kubectl create secret generic mysql-secret   --namespace=mysql-ns   --from-literal=mysql-root-password='MySQL@12345'
kubectl create secret generic mysql-secret   --namespace=mysql-task   --from-literal=mysql-root-password='MySQL@12345'
kubectl get secrets -n mysql-task 
kubectl describe secret mysql-secret -n mysql-task 
vim mysql-service.yml
kubectl apply -f mysql-service.yml 
kubectl get svc -n mysql-task 
vim mysql-service.yml
kubectl apply -f mysql-service.yml 
vim mysql-service.yml
kubectl apply -f mysql-service.yml 
cat mysql-service.yml 
vim mysql-service.yml
kubectl apply -f mysql-service.yml 
vim mysql-service.yml
kubectl apply -f mysql-service.yml 
kubectl get secret svc -n mysql-task 
kubectl get secret,svc -n mysql-task 
vim mysql-statefulset.yml
kubectl apply -f mysql-statefulset.yml 
kubectl get pods -n mysql-task 
kubectl get pods -n mysql-task -w
kubectl get pvc -n mysql-task 
HISTOTY
history
kubectl get pods -n mysql-task 
kubectl get pvc -n mysql-task 
kubectl exec -it mysql-0 -n mysql-task --bash
kubectl exec -it mysql-0 -n mysql-task -- bash
kubectl describe secret mysql-secrect -n mysql-task 
kubectl describe secret mysql-secret -n mysql-task 
mysql -u root -p
sudo apt install mysql-client-core
mysql -u root -p
ls
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
ls
ns
kubectl get ns
kubectl delete ns sts-ns`
kubectlgetsvc
kubectl get svc -n argocd
kubectl delete ns sts-ns
kubectl edit -n argocd svc argocd-server
kubectl get svc -n argocd
kubectl get deployment -n argocd 
kubectl get pods
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d; echo
