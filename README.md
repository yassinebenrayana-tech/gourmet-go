🚀 GourmetGo: Distributed Order Management System
GourmetGo is a cloud-native microservices application built with Spring Boot 3 and Java 21. It demonstrates a robust implementation of distributed transactions using the Saga Orchestration Pattern and high-performance inter-service communication via gRPC.

🏗️ Architecture Overview
The system consists of three core microservices, each with its own isolated database to ensure loose coupling and scalability:

Service,Responsibility,Port
Order Service,Saga Orchestrator & Order Lifecycle,50051
Kitchen Service,Recipe Management & Meal Prep,50052
Accounting Service,Invoicing & Payment Processing,50053

🚦 Saga Workflow (Orchestration)
The system ensures data consistency across services using a state-machine approach:

Order Created: Status is initially set to PENDING.

Kitchen Check: Orchestrator calls the Kitchen Service to verify availability.

Payment Processing: Orchestrator calls the Accounting Service to generate an invoice.

Completion: Once both services respond successfully, the order status is updated to COMPLETED.

🛠️ Technical Stack
Backend: Spring Boot 3.x, Java 21

Communication: gRPC (Protocol Buffers)

Persistence: PostgreSQL (Individual containers per service)

DevOps: Docker, Docker Compose, GitHub Actions (CI/CD)

Migration: Flyway

🚀 Getting Started
📋 Prerequisites
Docker & Docker Compose

JDK 21

Maven

💻 Running the System
Clone & Infrastructure:

Bash
git clone https://github.com/yassinebenrayana-tech/gourmet-go.git
docker-compose up -d
Run Services:
Launch OrderServer, KitchenServer, and AccountingServer from your IDE or terminal:

Bash
mvn spring-boot:run
📈 CI/CD Pipeline
This project features an automated GitHub Actions pipeline:

Build: Maven compilation and unit testing.

Dockerize: Multi-stage builds for optimized images.

Registry: Images pushed to Docker Hub (benrayanayassine/gourmet-go).

🔮 Future Roadmap
Event-Streaming: Migrating gRPC calls to Apache Kafka.

Observability: Adding Prometheus & Grafana dashboards.

Security: Centralized JWT Authentication via API Gateway.
