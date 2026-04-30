🚀 GourmetGo: Distributed Order Management System
GourmetGo is a cloud-native microservices application built with Spring Boot 3 and Java 21. It demonstrates a robust implementation of distributed transactions using the Saga Orchestration Pattern and high-performance inter-service communication via gRPC.

🏗️ Architecture Overview
The system consists of three core microservices, each with its own isolated database to ensure loose coupling and scalability:

Order Service: Acts as the Saga Orchestrator. It manages the lifecycle of an order and coordinates with other services.

Kitchen Service: Handles meal preparation logic and recipe management.

Accounting Service: Manages invoicing and payment processing.

🛠️ Tech Stack
Backend: Spring Boot 3.x, Java 21

Communication: gRPC (Protocol Buffers)

Database: PostgreSQL (Independent instances per service)

DevOps: Docker, Docker Compose, GitHub Actions (CI/CD)

Migration: Flyway

🚦 Saga Workflow (Orchestration)
The system ensures data consistency across services using a state-machine approach:

Order Created: Status set to PENDING.

Kitchen Check: Orchestrator calls Kitchen Service to verify and start preparation.

Payment: Orchestrator calls Accounting Service to generate an invoice.

Completion: Once both services respond successfully, the order status is updated to COMPLETED.

🚀 Getting Started
Prerequisites
Docker & Docker Compose

JDK 21

Maven

Running the System
Clone the repository:

Bash
git clone https://github.com/yassinebenrayana-tech/gourmet-go.git
Spin up the databases:

Bash
docker-compose up -d
Build and Run Services:
Run each service (Order, Kitchen, Accounting) from your IDE or via Maven:

Bash
mvn spring-boot:run
🧪 Testing & Results
Since the services communicate via gRPC, you can manually verify the persistence and communication:

Populate Data: Connect to the Order DB (Port 5431) and insert initial dishes via SQL.

Database Verification: Use SELECT * FROM orders; to track the state transitions of your orders.

Service Health: Monitor the logs to ensure gRPC connections are established on ports 50051, 50052, and 50053.

📈 CI/CD Pipeline
This project includes a fully automated GitHub Actions workflow that:

Compiles and tests the code using Maven.

Builds multi-stage Docker images for each microservice.

Pushes the images to Docker Hub (benrayanayassine/gourmet-go).

🚀 Future Roadmap & Enhancements
Event-Driven Evolution: Transition from gRPC-based orchestration to Apache Kafka or RabbitMQ for better asynchronous handling.

Observability Stack: Integrate Prometheus and Grafana for metrics, and Jaeger for distributed tracing.

API Gateway: Implement Spring Cloud Gateway for centralized routing and security.

Resilience Patterns: Add Circuit Breakers using Resilience4j to prevent cascading failures.
