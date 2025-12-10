## k3s commands

### 1. **K3s Installation & System Management**

* **Install K3s (Master Node)**:
  `curl -sfL https://get.k3s.io | sh -`
* **Install K3s without servicelb and Traefik**:
  `curl -sfL https://get.k3s.io | sh -s - server --disable servicelb --disable traefik --write-kubeconfig-mode 644`
  `export KUBECONFIG=/etc/rancher/k3s/k3s.yaml`
* **Uninstall K3s**:
  `/usr/local/bin/k3s-uninstall.sh`
* **Start K3s**:
  `sudo systemctl start k3s`
* **Stop K3s**:
  `sudo systemctl stop k3s`
* **Restart K3s**:
  `sudo systemctl restart k3s`
* **Check K3s Status**:
  `sudo systemctl status k3s`

### 2. **Cluster Management**

* **Get Nodes**:
  `kubectl get nodes`
* **Get Node Details**:
  `kubectl get nodes -o wide`
* **Get Cluster Info**:
  `kubectl cluster-info`
* **Get Pods**:
  `kubectl get pods`
* **Get Pods in All Namespaces**:
  `kubectl get pods --all-namespaces`
* **Get Services**:
  `kubectl get svc`
* **Get Deployments**:
  `kubectl get deployments`
* **Get Component Statuses**:
  `kubectl get componentstatuses`
* **Get Ingress**:
  `kubectl get ingress --all-namespaces`
* **Get Node Labels**:
  `kubectl get node <node-name> --show-labels`
* **Scale Deployment**:
  `kubectl scale deployment <deployment-name> --replicas=<number>`
* **Apply YAML File**:
  `kubectl apply -f <file>.yaml`
* **Delete Resource from YAML**:
  `kubectl delete -f <file>.yaml`
* **Exec into Pod**:
  `kubectl exec -it <pod-name> curl localhost`
* **Label Node**:
  `kubectl label nodes <node-name> <key>=<value>`
* **Get Labels**:
  `kubectl get node <node-name> --show-labels`
* **Rollout Restart**:
  `kubectl rollout restart deployment <deployment-name>`
* **Describe Pod**:
  `kubectl describe pod <pod-name>`
* **Get Pod Logs**:
  `kubectl logs <pod-name> --previous`
* **Delete deployment**:
  `kubectl delete deployment <deployment-name>`  
* **Delete service**:
  `kubectl delete service <service-name>` 
* **Config view**:
  `kubectl config view `  
* **Cluster info**:
  `kubectl cluster-info`  
* **kubeconfig context**:
  `kubectl config current-context`  

### 3. **K3s Agent (Worker Node)**

* **Install K3s Agent**:
  `curl -sfL https://get.k3s.io | K3S_URL=https://<master-ip>:6443 K3S_TOKEN=<token> sh -`
* **Check Agent Status**:
  `sudo systemctl status k3s-agent`
* **Stop K3s Agent**:
  `sudo systemctl stop k3s-agent`
* **Restart K3s Agent**:
  `sudo systemctl restart k3s-agent`


### 4. **Kubeconfig & Dashboard**

* **Set Kubeconfig**:
  `export KUBECONFIG=/etc/rancher/k3s/k3s.yaml`
* **Set kubeconfig for `kubectl`**:
  `sudo cp /etc/rancher/k3s/k3s.yaml ~/.kube/config && sudo chown $USER:$USER ~/.kube/config`
* **Access K3s Kubernetes Dashboard**:
  `kubectl proxy --address='0.0.0.0' --port=8001 --accept-hosts='^*$'`

### 5. **Helm Commands**

* **Install Helm**:
  `curl -fsSL -o get_helm.sh https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 && sh get_helm.sh`
* **Add Helm Repository**:
  `helm repo add <repo-name> <repo-url>`
* **Update Helm Repositories**:
  `helm repo update`
* **Install Helm Chart**:
  `helm install <release-name> <chart-name>`
* **List Helm Releases**:
  `helm list`
* **Uninstall Helm Release**:
  `helm uninstall <release-name>`
* **Search for Helm Chart**:
  `helm search <chart-name>`
* **Get Helm Version**:
  `helm version`

### 6. **System & Cluster Diagnostics**

* **Check K3s Version**:
  `k3s --version`
* **Check Logs for K3s**:
  `journalctl -u k3s -f`
* **System Dump**:
  `k3s system dump`
* **Get System Information**:
  `k3s system dump`
* **Get pod logs**:
  `kubectl logs <pod-name> --previous`
* **Container images list**:
  `sudo ctr -n k8s.io images list`  
* **Container images prune**:
  `sudo ctr -n k8s.io images prune`  

### 7. **Troubleshooting & Node Management**

* **Describe Node**:
  `kubectl describe node <node-name>`
* **Drain Node**:
  `kubectl drain <node-name> --ignore-daemonsets`
* **Uncordon Node**:
  `kubectl uncordon <node-name>`
* **View Pod's Events**:
  `kubectl get events --namespace=<namespace>`

### 8. **Networking & Services**

* **Port Forwarding**:
  `kubectl port-forward <pod-name> <local-port>:<pod-port>`
* **Expose Service as LoadBalancer**:
  `kubectl expose deployment <deployment-name> --type=LoadBalancer --name=<service-name>`

### 9. **Persistent Storage**

* **Create Persistent Volume (PV)**:

  ```yaml
  apiVersion: v1
  kind: PersistentVolume
  metadata:
    name: <pv-name>
  spec:
    capacity:
      storage: 1Gi
    accessModes:
      - ReadWriteOnce
    hostPath:
      path: /mnt/data
  ```
* **Create Persistent Volume Claim (PVC)**:

  ```yaml
  apiVersion: v1
  kind: PersistentVolumeClaim
  metadata:
    name: <pvc-name>
  spec:
    accessModes:
      - ReadWriteOnce
    resources:
      requests:
        storage: 1Gi
  ```

### 10. **Container Management (with `ctr`)**

* **List K3s Images**:
  `sudo ctr -n k8s.io images list`
* **Prune Unused Images**:
  `sudo ctr -n k8s.io image prune`

### 11. **Proxy Commands**

* **Start `kubectl` Proxy**:
  `kubectl proxy`
* **Start Proxy with Custom Address/Port**:
  `kubectl proxy --address='0.0.0.0' --port=8001 --accept-hosts='^*$'`
