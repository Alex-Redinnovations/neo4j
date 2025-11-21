// ETAPA 0: Limpa completamente o banco de dados para evitar duplicatas
MATCH (n) DETACH DELETE n;

// ETAPA 1: Criar os nós de Especialidade
CREATE (:Especialidade {nome: 'Pediatra'});
CREATE (:Especialidade {nome: 'Oftalmologista'});
CREATE (:Especialidade {nome: 'Cardiologista'});

// ETAPA 2: Criar os nós de Médico e associá-los às Especialidades
CREATE (:Medico {nome: 'Dr. Carlos Andrade'});
CREATE (:Medico {nome: 'Dra. Ana Beatriz'});
CREATE (:Medico {nome: 'Dr. João Pedro'});
CREATE (:Medico {nome: 'Dra. Fernanda Lima'});
CREATE (:Medico {nome: 'Dr. Roberto Martins'});
CREATE (:Medico {nome: 'Dra. Lúcia Ferreira'});

MATCH (m:Medico {nome: 'Dr. Carlos Andrade'}), (e:Especialidade {nome: 'Cardiologista'}) CREATE (m)-[:ESPECIALISTA_EM]->(e);
MATCH (m:Medico {nome: 'Dra. Ana Beatriz'}), (e:Especialidade {nome: 'Cardiologista'}) CREATE (m)-[:ESPECIALISTA_EM]->(e);
MATCH (m:Medico {nome: 'Dr. João Pedro'}), (e:Especialidade {nome: 'Pediatra'}) CREATE (m)-[:ESPECIALISTA_EM]->(e);
MATCH (m:Medico {nome: 'Dra. Fernanda Lima'}), (e:Especialidade {nome: 'Pediatra'}) CREATE (m)-[:ESPECIALISTA_EM]->(e);
MATCH (m:Medico {nome: 'Dr. Roberto Martins'}), (e:Especialidade {nome: 'Oftalmologista'}) CREATE (m)-[:ESPECIALISTA_EM]->(e);
MATCH (m:Medico {nome: 'Dra. Lúcia Ferreira'}), (e:Especialidade {nome: 'Oftalmologista'}) CREATE (m)-[:ESPECIALISTA_EM]->(e);

// ETAPA 3: Criar os nós de Hospital
CREATE (:Hospital {nome: 'Hospital Central'});
CREATE (:Hospital {nome: 'Hospital São Lucas'});
CREATE (:Hospital {nome: 'Hospital da Criança'});
CREATE (:Hospital {nome: 'Hospital de Olhos'});
CREATE (:Hospital {nome: 'Hospital do Coração'});

// ETAPA 4: Criar os relacionamentos de atendimento dos Médicos nos Hospitais
MATCH (m:Medico {nome: 'Dr. Carlos Andrade'}), (h:Hospital {nome: 'Hospital do Coração'}) CREATE (m)-[:ATENDE_EM]->(h);
MATCH (m:Medico {nome: 'Dra. Ana Beatriz'}), (h:Hospital {nome: 'Hospital do Coração'}) CREATE (m)-[:ATENDE_EM]->(h);
MATCH (m:Medico {nome: 'Dra. Ana Beatriz'}), (h:Hospital {nome: 'Hospital Central'}) CREATE (m)-[:ATENDE_EM]->(h);
MATCH (m:Medico {nome: 'Dr. João Pedro'}), (h:Hospital {nome: 'Hospital da Criança'}) CREATE (m)-[:ATENDE_EM]->(h);
MATCH (m:Medico {nome: 'Dra. Fernanda Lima'}), (h:Hospital {nome: 'Hospital da Criança'}) CREATE (m)-[:ATENDE_EM]->(h);
MATCH (m:Medico {nome: 'Dra. Fernanda Lima'}), (h:Hospital {nome: 'Hospital São Lucas'}) CREATE (m)-[:ATENDE_EM]->(h);
MATCH (m:Medico {nome: 'Dr. Roberto Martins'}), (h:Hospital {nome: 'Hospital de Olhos'}) CREATE (m)-[:ATENDE_EM]->(h);
MATCH (m:Medico {nome: 'Dra. Lúcia Ferreira'}), (h:Hospital {nome: 'Hospital de Olhos'}) CREATE (m)-[:ATENDE_EM]->(h);
MATCH (m:Medico {nome: 'Dra. Lúcia Ferreira'}), (h:Hospital {nome: 'Hospital Central'}) CREATE (m)-[:ATENDE_EM]->(h);

// ETAPA 5: Criar os nós de Plano de Saúde
CREATE (:PlanoDeSaude {nome: 'Plano Essencial'});
CREATE (:PlanoDeSaude {nome: 'Plano Completo'});
CREATE (:PlanoDeSaude {nome: 'Plano Premium'});

// ETAPA 6: Criar os relacionamentos de quais Planos de Saúde os Médicos aceitam
MATCH (m:Medico {nome: 'Dr. Carlos Andrade'}), (p:PlanoDeSaude {nome: 'Plano Premium'}) CREATE (m)-[:ACEITA]->(p);
MATCH (m:Medico {nome: 'Dra. Ana Beatriz'}), (p:PlanoDeSaude {nome: 'Plano Completo'}) CREATE (m)-[:ACEITA]->(p);
MATCH (m:Medico {nome: 'Dr. João Pedro'}), (p:PlanoDeSaude {nome: 'Plano Essencial'}) CREATE (m)-[:ACEITA]->(p);
MATCH (m:Medico {nome: 'Dr. João Pedro'}), (p:PlanoDeSaude {nome: 'Plano Completo'}) CREATE (m)-[:ACEITA]->(p);
MATCH (m:Medico {nome: 'Dra. Fernanda Lima'}), (p:PlanoDeSaude {nome: 'Plano Completo'}) CREATE (m)-[:ACEITA]->(p);
MATCH (m:Medico {nome: 'Dr. Roberto Martins'}), (p:PlanoDeSaude {nome: 'Plano Premium'}) CREATE (m)-[:ACEITA]->(p);
MATCH (m:Medico {nome: 'Dra. Lúcia Ferreira'}), (p:PlanoDeSaude {nome: 'Plano Completo'}) CREATE (m)-[:ACEITA]->(p);

// ETAPA 7: Criar os nós de Paciente e associá-los aos seus Planos de Saúde
CREATE (:Paciente {nome: 'Ana Silva'});
CREATE (:Paciente {nome: 'Bruno Costa'});
CREATE (:Paciente {nome: 'Carla Dias'});
CREATE (:Paciente {nome: 'Daniel Alves'});
CREATE (:Paciente {nome: 'Eduarda Souza'});

MATCH (p:Paciente {nome: 'Ana Silva'}), (ps:PlanoDeSaude {nome: 'Plano Completo'}) CREATE (p)-[:POSSUI]->(ps);
MATCH (p:Paciente {nome: 'Bruno Costa'}), (ps:PlanoDeSaude {nome: 'Plano Essencial'}) CREATE (p)-[:POSSUI]->(ps);
MATCH (p:Paciente {nome: 'Carla Dias'}), (ps:PlanoDeSaude {nome: 'Plano Premium'}) CREATE (p)-[:POSSUI]->(ps);
MATCH (p:Paciente {nome: 'Daniel Alves'}), (ps:PlanoDeSaude {nome: 'Plano Completo'}) CREATE (p)-[:POSSUI]->(ps);
MATCH (p:Paciente {nome: 'Eduarda Souza'}), (ps:PlanoDeSaude {nome: 'Plano Premium'}) CREATE (p)-[:POSSUI]->(ps);

// ETAPA 8: Criar o histórico de Consultas, associando Pacientes e Médicos
MATCH (p:Paciente {nome: 'Ana Silva'}), (m:Medico {nome: 'Dra. Ana Beatriz'}) CREATE (p)-[:FEZ_CONSULTA]->(c:Consulta {data: '2024-10-15'})-[:REALIZADA_POR]->(m);
MATCH (p:Paciente {nome: 'Bruno Costa'}), (m:Medico {nome: 'Dr. João Pedro'}) CREATE (p)-[:FEZ_CONSULTA]->(c:Consulta {data: '2024-11-05'})-[:REALIZADA_POR]->(m);
MATCH (p:Paciente {nome: 'Carla Dias'}), (m:Medico {nome: 'Dr. Carlos Andrade'}) CREATE (p)-[:FEZ_CONSULTA]->(c:Consulta {data: '2024-11-10'})-[:REALIZADA_POR]->(m);
MATCH (p:Paciente {nome: 'Daniel Alves'}), (m:Medico {nome: 'Dra. Fernanda Lima'}) CREATE (p)-[:FEZ_CONSULTA]->(c:Consulta {data: '2024-11-12'})-[:REALIZADA_POR]->(m);
MATCH (p:Paciente {nome: 'Eduarda Souza'}), (m:Medico {nome: 'Dr. Roberto Martins'}) CREATE (p)-[:FEZ_CONSULTA]->(c:Consulta {data: '2024-11-20'})-[:REALIZADA_POR]->(m);
MATCH (p:Paciente {nome: 'Ana Silva'}), (m:Medico {nome: 'Dra. Lúcia Ferreira'}) CREATE (p)-[:FEZ_CONSULTA]->(c:Consulta {data: '2025-01-22'})-[:REALIZADA_POR]->(m);
MATCH (p:Paciente {nome: 'Carla Dias'}), (m:Medico {nome: 'Dr. Roberto Martins'}) CREATE (p)-[:FEZ_CONSULTA]->(c:Consulta {data: '2025-02-18'})-[:REALIZADA_POR]->(m);
MATCH (p:Paciente {nome: 'Bruno Costa'}), (m:Medico {nome: 'Dra. Fernanda Lima'}) CREATE (p)-[:FEZ_CONSULTA]->(c:Consulta {data: '2025-03-01'})-[:REALIZADA_POR]->(m);
MATCH (p:Paciente {nome: 'Daniel Alves'}), (m:Medico {nome: 'Dra. Ana Beatriz'}) CREATE (p)-[:FEZ_CONSULTA]->(c:Consulta {data: '2025-04-09'})-[:REALIZADA_POR]->(m);
MATCH (p:Paciente {nome: 'Ana Silva'}), (m:Medico {nome: 'Dr. Carlos Andrade'}) CREATE (p)-[:FEZ_CONSULTA]->(c:Consulta {data: '2025-05-14'})-[:REALIZADA_POR]->(m);