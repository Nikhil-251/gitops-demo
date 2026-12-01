Desired state for the GitOps with ArgoCD, ArgoCD deploys from this repo

| apps dir - Plain Kubernetes Manifests | 
 helm - Helm Charts | 
 kustomize - kustomize layers for base and overlays for dev, prod | 
 Rule - Change this repo to change the cluster | 

---------------------------------------
.
├── applications
│   └── nginx
---------------------------------------
├── helm
│   └── nginx-chart
│       └── .gitkeep
---------------------------------------
├── kustomize
│   ├── base
│   │   └── .gitkeep
---------------------------------------
│   └── overlays
│       ├── dev
│       │   └── .gitkeep
│       └── prod
│           └── .gitkeep
---------------------------------------
└── README.md

9 directories, 5 files
