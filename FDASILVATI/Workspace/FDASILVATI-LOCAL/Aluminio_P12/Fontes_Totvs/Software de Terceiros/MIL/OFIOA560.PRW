// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 26     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "PROTHEUS.CH"
#include "OFIOA560.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOA560 ³ Autor ³ Andre Luis Almeida                ³ Data ³ 04/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastro de Tabelas Genericas do Gestao de Concessionarias ( VX5 )     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Oficina / Auto-Pecas / Veiculos                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOA560(cParTab)
Local cFilVX5     := xFilial("VX5")
Local ni          := 0
Local aVX5        := {}
Local aAux        := {}
Local lErro       := .f.
Local aTab        := {}
Local aRet        := {}
Local aParamBox   := {}
Local cCodMar     := GetNewPar("MV_MIL0006","")
Private cVX5      := ""
Private cCadastro := STR0001 // Tabelas Genericas do Gestao de Concessionarias
Private aRotina   := MenuDef()
Private cTabBloq  := "028/"
Default cParTab   := ""

/////////////
// TABELAS //
/////////////
//
aAdd(aVX5,{"000","001",STR0014,"S"}) // Modalidade de Endividamento
//
aAdd(aVX5,{"000","002",STR0015,"S"}) // Tipos de Infra
//
aAdd(aVX5,{"000","003",STR0016,"S"}) // Culturas
//
// Tabelas especificas para a marca John Deere 
If cCodMar == "JD"
	aAdd(aVX5,{'000','004','Tipo de Cliente - John Deere','S'})
	aAdd(aVX5,{'000','005','Unidade de Medida - John Deere','S'})
	aAdd(aVX5,{'000','006','Tipo de Garantia - John Deere','S'})
	aAdd(aVX5,{'000','007','Finalidade - John Deere','S'})
	aAdd(aVX5,{'000','008','Aplicacao para Garantia de Bateria - John Deere','S'})
	aAdd(aVX5,{'000','009','Aplicacao para Garantia de Track - John Deere','S'})
	aAdd(aVX5,{'000','010','Subtipo de Garantia - John Deere','S'})
	aAdd(aVX5,{'000','011','Falha - John Deere','S'})
	aAdd(aVX5,{'000','012','Tempo de Maquina Parada - John Deere','S'})
	aAdd(aVX5,{'000','013','Tipo de Autorizacao Especial - John Deere','S'})
	aAdd(aVX5,{'000','014','Intervalo de Servico - John Deere','S'})
	aAdd(aVX5,{'000','015','Tipo de Maquina - John Deere','S'})
	aAdd(aVX5,{'000','016','Status de Garantia - John Deere','S'})
	aAdd(aVX5,{'000','017','Tipo de Servico - John Deere','S'})
	aAdd(aVX5,{'000','018','Localidade de Servico - John Deere','S'})
	aAdd(aVX5,{'000','019','Tipo de Pmp - John Deere','S'})
	aAdd(aVX5,{'000','020','Tipo de Garantia - John Deere','S'})
	aAdd(aVX5,{'000','021','Status de Contrato - John Deere','S'})
	aAdd(aVX5,{'000','022','Cód. Outros Creditos - John Deere','S'})
	aAdd(aVX5,{'000','023','Status de Maquina - John Deere','S'})
	aAdd(aVX5,{'000','024','Falha (Bateria) - John Deere','S'})
EndIf
//
aAdd(aVX5,{'000',"025",STR0017,"S"}) // Perfil do Cliente
//
aAdd(aVX5,{'000',"026",STR0018,"S"}) // Campanha da Oportunidade  de Negócio
//
aAdd(aVX5,{'000',"027",STR0019,"S"}) // Tipos de Mídia 
//
aAdd(aVX5,{'000','028',STR0020,'S'}) // Marcas
//
If cCodMar == "JD"
	aAdd(aVX5,{'000','029','Codigo de troca - John Deere','S'})
EndIf
aAdd(aVX5,{'000','030',STR0021,'S'}) // Bancos

aAdd(aVX5,{'000','031',STR0022,'S'}) // Fase Financiamento
aAdd(aVX5,{'000','032',STR0023,'S'}) // Linha de Credito
aAdd(aVX5,{'000','033',STR0024,'S'}) // Segmentos de Mercados
aAdd(aVX5,{'000','034',STR0025,'S'}) // Codigos de Falha
aAdd(aVX5,{'000','035',STR0026,'S'}) // Agrupadores Metas de Vendas
If cCodMar == "JD"
	aAdd(aVX5,{'000','036',"Tipos de Pedido",'S'}) // Tipos de Pedido
EndIf

aAdd(aVX5, {'000', '037', STR0028, 'S'})
aAdd(aVX5, {'000', '038', STR0029, 'S'})

// Tabelas especificas para a marca New Holland Construction
If cCodMar == "NHC"
	aAdd(aVX5, {'000', '039', 'TIPO DE GARANTIA - NEW HOLLAND CONSTRUCTION', 'S'})
	aAdd(aVX5, {'039', '1', 'ESTOQUE', 'S'})
	aAdd(aVX5, {'039', '3', 'CLIENTES', 'S'})
	
	aAdd(aVX5, {'000', '040', 'CODIGO DE FALHA - NEW HOLLAND CONSTRUCTION', 'S'})
	aAdd(aVX5, {'040','01','REVISOES - INSPECOES', 'S'})
	aAdd(aVX5, {'040','02','REGULAGEM, CALIBRACAO OU AJUSTE INTERNO', 'S'})
	aAdd(aVX5, {'040','03','REPARO DE SERVICO AUTORIZADO', 'S'})
	aAdd(aVX5, {'040','06','NAO FUNCIONAMENTO', 'S'})
	aAdd(aVX5, {'040','07','DESEMPENHO INSUFICIENTE', 'S'})
	aAdd(aVX5, {'040','08','PARTIDA DIFICIL', 'S'})
	aAdd(aVX5, {'040','09','EXCESSO DE RUIDOS', 'S'})
	aAdd(aVX5, {'040','10','EXCESSO DE VIBRACAO', 'S'})
	aAdd(aVX5, {'040','11','EXCESSO DE FUMACA', 'S'})
	aAdd(aVX5, {'040','12','LUBRIFICACAO INSUFICIENTE', 'S'})
	aAdd(aVX5, {'040','15','PERDAS DE PRESSAO', 'S'})
	aAdd(aVX5, {'040','16','PRESSAO IRREGULAR OU INSUFICIENTE', 'S'})
	aAdd(aVX5, {'040','17','CONSUMO EXCESSIVO DE COMBUSTIVEL', 'S'})
	aAdd(aVX5, {'040','18','CONSUMO EXCESSO DE OLEO LUBRIFICANTE', 'S'})
	aAdd(aVX5, {'040','24','ABERTURA EM APURACAO', 'S'})
	aAdd(aVX5, {'040','25','DIFICULDADE DE OPERACAO ESFORCO EXCESSIVO', 'S'})
	aAdd(aVX5, {'040','26','DIFICULDADE NA ABERTURA OU FECHAMENTO', 'S'})
	aAdd(aVX5, {'040','27','DESENGATE ESPONTANEO', 'S'})
	aAdd(aVX5, {'040','28','VIBRACAO', 'S'})
	aAdd(aVX5, {'040','29','PATINAMENTO', 'S'})
	aAdd(aVX5, {'040','30','FALHA NA SEGURANCA', 'S'})
	aAdd(aVX5, {'040','31','ENDURECIMENTO', 'S'})
	aAdd(aVX5, {'040','32','TRAVAMENTO', 'S'})
	aAdd(aVX5, {'040','33','INTERFERENCIA', 'S'})
	aAdd(aVX5, {'040','34','CURSO IRREGULAR', 'S'})
	aAdd(aVX5, {'040','35','FALHA NO RETORNO', 'S'})
	aAdd(aVX5, {'040','38','FIXACAO INSUFICIENTE', 'S'})
	aAdd(aVX5, {'040','39','FOLGA EXCESSIVA', 'S'})
	aAdd(aVX5, {'040','40','DESALINHAMENTO OU FORA DO ESQUADRO', 'S'})
	aAdd(aVX5, {'040','44','ONDULACAO - ENRUGAMENTO', 'S'})
	aAdd(aVX5, {'040','45','DEFORMACAO - EMPENAMENTO', 'S'})
	aAdd(aVX5, {'040','46','CORROSAO - DESCAMACAO', 'S'})
	aAdd(aVX5, {'040','47','DESGASTE - FORMACAO DE SULCOS', 'S'})
	aAdd(aVX5, {'040','48','RUPTURA - TRINCA', 'S'})
	aAdd(aVX5, {'040','49','RUPTURA DA ROSCA', 'S'})
	aAdd(aVX5, {'040','50','RACHADURA', 'S'})
	aAdd(aVX5, {'040','51','DESGASTE', 'S'})
	aAdd(aVX5, {'040','52','SUPER AQUECIMENTO', 'S'})
	aAdd(aVX5, {'040','53','QUEIMA', 'S'})
	aAdd(aVX5, {'040','54','CURTO - CIRCUITO', 'S'})
	aAdd(aVX5, {'040','55','MAU CONTATO', 'S'})
	aAdd(aVX5, {'040','58','VAZAMENTO DE OLEO', 'S'})
	aAdd(aVX5, {'040','59','VAZAMENTO DE COMBUSTIVEL', 'S'})
	aAdd(aVX5, {'040','60','VAZAMENTO DE AGUA E ADITIVO', 'S'})
	aAdd(aVX5, {'040','61','VAZAMENTO DE FREON', 'S'})
	aAdd(aVX5, {'040','63','NIVEL DE FLUIDO BAIXO', 'S'})
	aAdd(aVX5, {'040','64','FALTA DE PECAS NA MONTAGEM', 'S'})
	aAdd(aVX5, {'040','66','MONTAGEM DEFEITUOSA', 'S'})
	aAdd(aVX5, {'040','67','DEFEITO DO PROCESSO', 'S'})
	aAdd(aVX5, {'040','68','DEFEITO NA SOLDA', 'S'})
	aAdd(aVX5, {'040','69','DEFEITOS DE FUNDICAO', 'S'})
	aAdd(aVX5, {'040','75','ENTUPIMENTO, OBSTRUCAO', 'S'})
	aAdd(aVX5, {'040','76','PRESENCA DE MATERIAL ESTRANHO OU IMPUREZAS', 'S'})
	aAdd(aVX5, {'040','78','INFILTRACAO OU ACUMULO DE AGUA', 'S'})
	aAdd(aVX5, {'040','79','INFILTRACAO DE AR', 'S'})
	aAdd(aVX5, {'040','80','ENTRADA DE POEIRA', 'S'})
	aAdd(aVX5, {'040','81','ENTRADA DE GAS DE ESCAPE', 'S'})
	aAdd(aVX5, {'040','86','AMASSADO', 'S'})
	aAdd(aVX5, {'040','87','OXIDACAO - CORROSAO', 'S'})
	aAdd(aVX5, {'040','88','FALHA DE VEDACAO', 'S'})
	aAdd(aVX5, {'040','90','DEFORMADO DA PINTURA', 'S'})
	aAdd(aVX5, {'040','91','MANCHAS OU ALTERACAO DA COR', 'S'})
	aAdd(aVX5, {'040','93','ARRANHAO, DESCASCADO', 'S'})
	aAdd(aVX5, {'040','94','PINTURA INSUFICIENTE', 'S'})
	aAdd(aVX5, {'040','95','PINTURA RACHADA', 'S'})
	aAdd(aVX5, {'040','96','BOLHAS NA PINTURA', 'S'})

	aAdd(aVX5, {'000', '041', 'TIPO DE RECLAMACAO - NEW HOLLAND CONSTRUCTION', 'S'})
	aAdd(aVX5, {'041', '10', 'NORMAL', 'S'})
	aAdd(aVX5, {'041', '19', 'BALCAO', 'S'})
	aAdd(aVX5, {'041', '23', 'PMP', 'S'})
	
	aAdd(aVX5, {'000', '042', 'CONDICAO DE GARANTIA - NEW HOLLAND CONSTRUCTION', 'S'})
	aAdd(aVX5, {'042', 'STD', 'STD', 'S'})
	
EndIf

//
If cCodMar == "JD"
	aAdd(aVX5,{'007','13','ANIMAIS / LACTACAO / ALIMENTACAO','S'})
	aAdd(aVX5,{'007','15','PLANTAS / GRAOS PEQUENOS','S'})
	aAdd(aVX5,{'007','16','CULTIVO ESPECIAL','S'})
	aAdd(aVX5,{'007','17','UTILIDADES GERAIS','S'})
	aAdd(aVX5,{'007','41','CONTRUCAO CASAS & EDIFICIOS','S'})
	aAdd(aVX5,{'007','43','SISTEMAS DE AGUA E ESGOTO','S'})
	aAdd(aVX5,{'007','49','RODOVIAS & RUAS','S'})
	aAdd(aVX5,{'007','71','AEROPORTOS','S'})
	aAdd(aVX5,{'007','74','FERROVIARIA','S'})
	aAdd(aVX5,{'007','81','COMPANHIA DE TELEFONE','S'})
	aAdd(aVX5,{'007','82','GAS, AGUA E ELETRICIDADE','S'})
	aAdd(aVX5,{'007','84','ATERROS (LIXO)','S'})
	aAdd(aVX5,{'007','87','PARQUES','S'})
	aAdd(aVX5,{'007','89','RESIDENCIAL','S'})
	aAdd(aVX5,{'007','90','CONCESSIONARIO JOHN DEERE','S'})
	aAdd(aVX5,{'007','92','MOVIMENTO DE RODOVIAS','S'})
	aAdd(aVX5,{'007','93','VIVEIROS E JARDINS','S'})
	aAdd(aVX5,{'007','94','CAMPOS DE GOLF','S'})
	aAdd(aVX5,{'007','95','INSTITUICÕES','S'})
	aAdd(aVX5,{'007','96','EMPRESA DE ALUGUEL INDEPENDENTE','S'})
	aAdd(aVX5,{'007','98','INDEFINIDO','S'})
	//
	aAdd(aVX5,{'004','01','COMERCIAL','S'})
	aAdd(aVX5,{'004','02','GOVERNO FEDERAL','S'})
	aAdd(aVX5,{'004','03','ESTADO / REGIAO','S'})
	aAdd(aVX5,{'004','04','PAIS','S'})
	aAdd(aVX5,{'004','05','CIDADE','S'})
	aAdd(aVX5,{'004','06','FORCAS ARMADAS','S'})
	aAdd(aVX5,{'004','07','CONTA NACIONAL','S'})
	aAdd(aVX5,{'004','08','RESIDENCIAL','S'})
	aAdd(aVX5,{'004','09','FAZENDA','S'})
	aAdd(aVX5,{'004','L ','FROTA GRANDE (25-74)','S'})
	aAdd(aVX5,{'004','M ','FROTA MÉDIA (10-24)','S'})
	aAdd(aVX5,{'004','S ','FROTA PEQUENA (<10)','S'})
	aAdd(aVX5,{'004','V ','FROTA MUITO GRANDE (>74)','S'})
	//
	aAdd(aVX5,{'005','Acre','ACRES','S'})
	aAdd(aVX5,{'005','D','DIAS','S'})
	aAdd(aVX5,{'005','H','HORAS','S'})
	aAdd(aVX5,{'005','Hectar','HECTARES','S'})
	aAdd(aVX5,{'005','Hrs','SEPARATOR HOURS','S'})
	aAdd(aVX5,{'005','Km','KILOMETROS','S'})
	aAdd(aVX5,{'005','Mile','MILHAS','S'})
	aAdd(aVX5,{'005','Pc','FARDO','S'})
	//
	aAdd(aVX5,{'006','ZNRM','NORMAL','S'})
	aAdd(aVX5,{'006','ZPIP','PMP (PIP)','S'})
	aAdd(aVX5,{'006','ZPAR','PECAS','S'})
	aAdd(aVX5,{'006','ZSPA','AUTORIZACAO ESPECIAL','S'})
	aAdd(aVX5,{'006','ZZTK','ESTEIRAS','S'})
	aAdd(aVX5,{'006','ZZBT','BATERIA','S'})
	aAdd(aVX5,{'006','ZZMK','MARKETING','S'})
	//
	aAdd(aVX5,{'008','AUTO','CARRO/CAMINHONETE MENOS DE 1T','S'})
	aAdd(aVX5,{'008','COPR','PRODUTO DO CONSUMIDOR','S'})
	aAdd(aVX5,{'008','CVEH','VEICULO COMERCIAL','S'})
	aAdd(aVX5,{'008','FIND','AGRICOLA OU INDUSTRIAL','S'})
	aAdd(aVX5,{'008','OTHR','OUTRO','S'})
	//
	aAdd(aVX5,{'009','AGRI','AGRICULTURA','S'})
	aAdd(aVX5,{'009','CONS','CONSTRUCAO','S'})
	//
	aAdd(aVX5,{'010','MTC','PLANO DE MANUTECAO','S'})
	//
	aAdd(aVX5,{'011','01','CURVADO/TORCIDO/DESALINHADO','S'})
	aAdd(aVX5,{'011','02','SOPRANDO','S'})
	aAdd(aVX5,{'011','03','QUEBRADO/RACHADO','S'})
	aAdd(aVX5,{'011','04','QUEIMADO','S'})
	aAdd(aVX5,{'011','05','CALIBRACAO','S'})
	aAdd(aVX5,{'011','06','FROUXO','S'})
	aAdd(aVX5,{'011','07','BATIDO','S'})
	aAdd(aVX5,{'011','08','CORROIDO','S'})
	aAdd(aVX5,{'011','09','CORTE','S'})
	aAdd(aVX5,{'011','10','CONEXAO ELETRICA','S'})
	aAdd(aVX5,{'011','11','FALHA ELETRICA','S'})
	aAdd(aVX5,{'011','12','AJUSTE IMPROPRIO','S'})
	aAdd(aVX5,{'011','13','FALTA DE POTENCIA','S'})
	aAdd(aVX5,{'011','14','VAZAMENTO','S'})
	aAdd(aVX5,{'011','15','CONSUMO DE OLEO','S'})
	aAdd(aVX5,{'011','16','OMITIDO/FALTANDO','S'})
	aAdd(aVX5,{'011','17','OUTRO (REQUER EXPLICACAO)','S'})
	aAdd(aVX5,{'011','18','FORA DO AJUSTE','S'})
	aAdd(aVX5,{'011','19','SUPERAQUECIDO','S'})
	aAdd(aVX5,{'011','20','ORIFICIO ALARGADO/POROSO','S'})
	aAdd(aVX5,{'011','21','PRESSAO BAIXA/ELEVADA','S'})
	aAdd(aVX5,{'011','22','ROTEAMENTO','S'})
	aAdd(aVX5,{'011','23','MARCADO/RANHURAS','S'})
	aAdd(aVX5,{'011','24','CURTO CIRCUITO/ENCIRCUITADO','S'})
	aAdd(aVX5,{'011','25','ENGATE DE MARCHA','S'})
	aAdd(aVX5,{'011','26','SOFTWARE REPROGRAMADO','S'})
	aAdd(aVX5,{'011','27','DESMANCHADO','S'})
	aAdd(aVX5,{'011','28','FUNDIDO','S'})
	aAdd(aVX5,{'011','29','VIBRACAO','S'})
	aAdd(aVX5,{'011','30','DESGASTADO','S'})
	aAdd(aVX5,{'011','31','INSTALADO PECA ERRADA','S'})
	//
	aAdd(aVX5,{'012','10','NENHUM TEMPO DE MAQUINA PARADA','S'})
	aAdd(aVX5,{'012','20','MENOS DE 4 HORAS','S'})
	aAdd(aVX5,{'012','30','MENOS DE 1 DIA','S'})
	aAdd(aVX5,{'012','40','MAIS DO QUE 1 DIA','S'})
	aAdd(aVX5,{'012','50','MAIS DO QUE 1 SEMANA','S'})
	aAdd(aVX5,{'012','60','DESCONHECIDO','S'})
	//
	aAdd(aVX5,{'013','01','ADMINIS. POR CONCESSIONARIA (C&F)','S'})
	aAdd(aVX5,{'013','02','GESTO DE BOA VONTADE','S'})
	aAdd(aVX5,{'013','03','PRODUTO','S'})
	aAdd(aVX5,{'013','04','EXPERIMENTAL/ENGENHARIA','S'})
	aAdd(aVX5,{'013','05','VENDAS','S'})
	aAdd(aVX5,{'013','06','POLITICA DE PROCESSAMENTO','S'})
	aAdd(aVX5,{'013','07','SERVICO PECA COM DEFEITO','S'})
	aAdd(aVX5,{'013','08','FIU','S'})
	aAdd(aVX5,{'013','09','SEGURO DE DESGASTE (C&F)','S'})
	aAdd(aVX5,{'013','10','SEGURO DE GIRO LUBRIFICAD (C&F)','S'})
	aAdd(aVX5,{'013','11','STRUCTURAL (C&F)','S'})
	//
	aAdd(aVX5,{'014','PDI','INSPECAO DE PRÉ ENTREGA','S'})
	aAdd(aVX5,{'014','ADI','INSPECAO APÓS A ENTREGA','S'})
	aAdd(aVX5,{'014','BRKN','BREAK-IN','S'})
	aAdd(aVX5,{'014','PRMO','PROMOCIONAL','S'})
	aAdd(aVX5,{'014','INST','INSTALACAO','S'})
	aAdd(aVX5,{'014','MNT1','PRIMEIRA MANUTENCAO','S'})
	aAdd(aVX5,{'014','MNT2','SEGUNDA MANUTENCAO','S'})
	aAdd(aVX5,{'014','MNT3','TERCEIRA MANUTENCAO','S'})
	aAdd(aVX5,{'014','MNT4','QUARTA MANUTENCAO','S'})
	aAdd(aVX5,{'014','MNT5','QUINTA MANUTENCAO','S'})
	aAdd(aVX5,{'014','MNT6','SEXTA MANUTENCAO','S'})
	aAdd(aVX5,{'014','MNT7','SETIMA MANUTENCAO','S'})
	aAdd(aVX5,{'014','MNT8','OITAVA MANUTENCAO','S'})
	//
	aAdd(aVX5,{'015','NORM','NORMAL','S'})
	aAdd(aVX5,{'015','AMS','COM AMS ','S'})
	aAdd(aVX5,{'015','TRACK','WITH TRACK NOT WHEELS','S'})
	aAdd(aVX5,{'015','TRAMS','TRACK WITH AMS','S'})
	//
	aAdd(aVX5,{'016','01','NOVO','S'})
	aAdd(aVX5,{'016','02','ENVIADO','S'})
	aAdd(aVX5,{'016','03','APROVADO (PAGO)','S'})
	aAdd(aVX5,{'016','04','REJEITADO','S'})
	aAdd(aVX5,{'016','05','DELETADO','S'})
	aAdd(aVX5,{'016','06','FORWARDED','S'})
	aAdd(aVX5,{'016','07','RETORNADO','S'})
	aAdd(aVX5,{'016','08','REVISADO','S'})
	aAdd(aVX5,{'016','09','AGUARDANDO NF','S'})
	aAdd(aVX5,{'016','12','NF ATUALIZADA','S'})
	//
	aAdd(aVX5,{'017','WTYLABORA','CONSERTAR','S'})
	aAdd(aVX5,{'017','WTYLABORB','LIMPAR','S'})
	aAdd(aVX5,{'017','WTYLABORC','SOLDAR','S'})
	aAdd(aVX5,{'017','WTYLABORD','SERVICO ESPECIAL','S'})
	aAdd(aVX5,{'017','WTYLABORI','REMOVER','S'})
	aAdd(aVX5,{'017','WTYLABORJ','TEMPO DESLOCAMENTO','S'})
	aAdd(aVX5,{'017','WTYLABORK','PULVERIZAR','S'})
	aAdd(aVX5,{'017','WTYLABORL','DIAGNOSTICO','S'})
	aAdd(aVX5,{'017','WTYLABORM','TEMPO ACESSO','S'})
	//
	aAdd(aVX5,{'018','01','OFICINA','S'})
	aAdd(aVX5,{'018','02','CAMPO','S'})
	//
	aAdd(aVX5,{'019','FASF','TROCA QUANDO FALHA','S'})
	aAdd(aVX5,{'019','MALF','OBRIGATORIO','S'})
	aAdd(aVX5,{'019','OPT','OPCIONAL','S'})
	aAdd(aVX5,{'019','PEP','PROGRAMA DE MELHORAMENTO DE PRODUTO','S'})
	aAdd(aVX5,{'019','SAFT','SEGURANCA','S'})
	//
	aAdd(aVX5,{'020','B','GARANTIA BASICA','S'})
	aAdd(aVX5,{'020','C','WEAR ASSURANCE','S'})
	aAdd(aVX5,{'020','D','GARANTIA PREDETERMINADA','S'})
	aAdd(aVX5,{'020','E','GARANTIA DE MOTOR','S'})
	aAdd(aVX5,{'020','F','MAIN FRAME','S'})
	aAdd(aVX5,{'020','G','EXTENDED WARRANTY (ENGINE)','S'})
	aAdd(aVX5,{'020','H','EXTENDED WARRANTY (POWERTRAIN & HYDRAULIC)','S'})
	aAdd(aVX5,{'020','J','JD PROMISE','S'})
	aAdd(aVX5,{'020','M','EMISSIONS WARRANTY','S'})
	aAdd(aVX5,{'020','P','EXTENDED WARRANTY (POWERTRAIN)','S'})
	aAdd(aVX5,{'020','Q','LIMITED BASIC','S'})
	aAdd(aVX5,{'020','S','STRUCTUREALL','S'})
	aAdd(aVX5,{'020','U','FACTORY UNDERCARRIAGE','S'})
	aAdd(aVX5,{'020','V','MAX LIFE','S'})
	aAdd(aVX5,{'020','W','WET TURN','S'})
	aAdd(aVX5,{'020','X','EXTENDED WARRANTY (COMPREHENSIVE)','S'})
	//
	aAdd(aVX5,{'021','AVAL','DISPONIVEL','S'})
	//
	aAdd(aVX5,{'022','WTYSUBL1','TAXAS MEIO AMBIENTE','S'})
	aAdd(aVX5,{'022','WTYSUBL2','SUBLOCACAO','S'})
	aAdd(aVX5,{'022','WTYSUBL3','REEMBOLSO REFRIG./ADITIVO','S'})
	aAdd(aVX5,{'022','WTYSUBL4','HAULING (U.S. SOUTH DAKOTA DEALERS ONLY)','S'})
	aAdd(aVX5,{'022','WTYSUBL5','DESLOCAMENTO - KM','S'})
	aAdd(aVX5,{'022','WTYSUBL6','DESLOCAMENTO - MILHAS','S'})
	aAdd(aVX5,{'022','WTYSUBL7','OUTROS','S'})
	aAdd(aVX5,{'022','WTYSUBL8','DESLOCAMENTO - FIXO','S'})
	//
	aAdd(aVX5,{'023','NEW','MAQUINA NOVA','S'})
	aAdd(aVX5,{'023','USED','MAQUINA USADA','S'})
	aAdd(aVX5,{'023','PRNT','PREVIOUSLY RENTED','S'})
	aAdd(aVX5,{'023','RNTL','RENTAL MACHINE','S'})
	aAdd(aVX5,{'023','CHCK','CONSULT MACHINE NOTES','S'})
	aAdd(aVX5,{'023','CVFM','CONVERSION FORM REQUIRED','S'})
	aAdd(aVX5,{'023','DEMO','DEMONSTRACAO','S'})
	aAdd(aVX5,{'023','DMGD','DAMAGED','S'})
	aAdd(aVX5,{'023','LCUK','LOCATION UNKNOWN','S'})
	aAdd(aVX5,{'023','MGRT','MIGRATED','S'})
	aAdd(aVX5,{'023','ONRT','RENTAL MACHINE','S'})
	aAdd(aVX5,{'023','PRMS','JD PROMISE','S'})
	aAdd(aVX5,{'023','STL1','SECURITY ISSUE','S'})
	aAdd(aVX5,{'023','STL2','SECURITY ISSUE','S'})
	aAdd(aVX5,{'023','STLP','PROB. PLACA DE NUMERO SERIE','S'})
	aAdd(aVX5,{'023','SUSP','GARANTIA SUSPENSA','S'})
	aAdd(aVX5,{'023','VOID','GARANTIA ANULADA','S'})
	aAdd(aVX5,{'023','WTOF','INSURANCE WRITE-OFF','S'})
	aAdd(aVX5,{'023','WXT1','APPROVED FOR WTY EXT WHEN SOLD','S'})
	aAdd(aVX5,{'023','WXT2','WARRANTY ALLOWED WHEN SOLD','S'})
	aAdd(aVX5,{'023','WXT3','WARRANTY END DATE EXTENDED','S'})
	aAdd(aVX5,{'023','FOWN','PRIMEIRO DONO','S'})
	aAdd(aVX5,{'023','SCRP','SCRAPPED','S'})
	//
	aAdd(aVX5,{'024','71','BATERIA CELULA MORTA','S'})
	aAdd(aVX5,{'024','72','CASO DEFEITUOSO','S'})
	aAdd(aVX5,{'024','73','POLARIDADE INVERTIDA','S'})
	aAdd(aVX5,{'024','74','NAO SEGURA CARGA','S'})
	aAdd(aVX5,{'024','75','OUTRO (REQUER EXPLICACAO)','S'})
EndIf
//
aAdd(aVX5,{'028','CHY','CHERY','S'})
aAdd(aVX5,{'028','GM' ,'DAFRA','S'})
aAdd(aVX5,{'028','FI' ,'FIAT','S'})
aAdd(aVX5,{'028','FD' ,'FORD','S'})
aAdd(aVX5,{'028','GM' ,'GENERAL MOTORS','S'})
aAdd(aVX5,{'028','HON','HONDA','S'})
aAdd(aVX5,{'028','HY' ,'HYUNDAI','S'})
aAdd(aVX5,{'028','KIA','KIA MOTORS','S'})
aAdd(aVX5,{'028','LIF','LIFAN','S'})
aAdd(aVX5,{'028','MAN','MAN','S'})
aAdd(aVX5,{'028','MIT','MITSUBISHI','S'})
aAdd(aVX5,{'028','NIS','NISSAN','S'})
aAdd(aVX5,{'028','REN','RENAULT','S'})
aAdd(aVX5,{'028','SCA','SCANIA','S'})
aAdd(aVX5,{'028','TOY','TOYOTA','S'})
aAdd(aVX5,{'028','VW' ,'VOLKSWAGEN','S'})
aAdd(aVX5,{'028','PEG','PEUGEOT','S'})
aAdd(aVX5,{'028','YAM','YAMAHA','S'})
aAdd(aVX5,{'028','JD' ,'JOHN DEERE','S'})
aAdd(aVX5,{'028','TMK','THERMO KING','S'})
aAdd(aVX5,{'028','NHC','NEW HOLLAND CONSTRUCTION','S'})
aAdd(aVX5,{'028','ATL','ATLAS COPCO','S'})
aAdd(aVX5,{'028','GHL','GHEL','S'})
aAdd(aVX5,{'028','KOM','KOMATSU','S'})
aAdd(aVX5,{'028','CHL','CHALLENGER','S'})

//
If cCodMar == "JD"
	aAdd(aVX5,{'029','0','NENHUMA PECA DEVE SER RETORNADA','S'})
	aAdd(aVX5,{'029','1','PECA DEVE SER RETORNADA','S'})
	aAdd(aVX5,{'029','2','ALGUMAS PECAS DEVEM SER RETORNADA','S'})
	aAdd(aVX5,{'029','3','TODAS AS PECAS RECEBIDAS','S'})
	aAdd(aVX5,{'029','4','NENHUMA PECA RECEBIDA','S'})
	aAdd(aVX5,{'029','5','ALGUMAS PECAS RETORNADAS','S'})
	aAdd(aVX5,{'029','6','TODAS AS PECAS RETORNADAS','S'})
	aAdd(aVX5,{'029','7','NENHUMA PECA RETORNADA','S'})
	aAdd(aVX5,{'029','8','PECA ERRADA RETORNADA','S'})

	aAdd(aVX5,{'036','ORD_EMER','MD','S'})
	aAdd(aVX5,{'036','ORD_ISO','IS','S'})
	aAdd(aVX5,{'036','ORD_SO','SO','S'})
	aAdd(aVX5,{'036','ORD_TS','TS','S'})
	aAdd(aVX5,{'036','ORD_WO','WO','S'})

EndIf

aAdd(aVX5,{'038','MAT',STR0049,'S'})
aAdd(aVX5,{'038','OLL',STR0050,'S'})
aAdd(aVX5,{'038','MOT',STR0030,'S'})
aAdd(aVX5,{'038','RR ',STR0031,'S'})
aAdd(aVX5,{'038','TO ',STR0032,'S'})
aAdd(aVX5,{'038','MO ',STR0033,'S'})
aAdd(aVX5,{'038','O01',STR0034,'S'})
aAdd(aVX5,{'038','O02',STR0035,'S'})
aAdd(aVX5,{'038','O03',STR0036,'S'})
aAdd(aVX5,{'038','O05',STR0037,'S'})
aAdd(aVX5,{'038','O07',STR0038,'S'})
aAdd(aVX5,{'038','O08',STR0039,'S'})
aAdd(aVX5,{'038','O09',STR0040,'S'})
aAdd(aVX5,{'038','O11',STR0041,'S'})
aAdd(aVX5,{'038','O12',STR0042,'S'})
aAdd(aVX5,{'038','O13',STR0043,'S'})
aAdd(aVX5,{'038','O15',STR0044,'S'})
aAdd(aVX5,{'038','M04',STR0045,'S'})
aAdd(aVX5,{'038','M10',STR0046,'S'})
aAdd(aVX5,{'038','M14',STR0047,'S'})
aAdd(aVX5,{'038','M06',STR0048,'S'})
//
aAdd(aVX5,{'000', '043', STR0051 , 'S'}) // Tipo de Serviço para Prestação de Serviços Diversos
aAdd(aVX5,{'000', '044', STR0052 , 'S'}) // Decisão de Venda
aAdd(aVX5,{'000', '045', STR0054 , 'S'}) // Complemento do Motor
//aAdd(aVX5,{'000', '046', STR0055 , 'S'}) // Familias de Peças
//
// TABELAS CUSTOMIZADAS //
//
If ExistBlock("OF560VX5")
	aAux := ExecBlock("OF560VX5",.f.,.f.,{ "1" , "" }) // 1 = Tabelas Customizadas de 'Z00' a 'ZZZ'
	If ValType(aAux) == "A"
		lErro := .f.
		For ni := 1 to len(aAux)
			If len(aAux[ni,1]) == 3 .and. aAux[ni,1] >= "Z00" .and. aAux[ni,1] <= "ZZZ"
				aAdd(aVX5,{ '000' , aAux[ni,1] , aAux[ni,2] , 'U' }) // Tabela Z?? customizada no VX5
			Else
				lErro := .t.
				Exit
			EndIf
		Next
		If lErro
			MsgStop(STR0053,STR0005) // Os códigos das tabelas customizadas devem ser de 'Z00' a 'ZZZ'. / Atenção
		EndIf
	EndIf
EndIf
// 
//aSort(aVX5,1,,{|x,y| x[3] < y[3] }) // Ordem: Descricao da Tabela
//
DbSelectArea("VX5")
DbSetOrder(1)
//
For ni := 1 to len(aVX5)
	VX5->(DbSeek(cFilVX5+aVX5[ni,1]+left(aVX5[ni,2]+space(10),10)))
	If !Found() .or. VX5->VX5_PROPRI == "U"
		RecLock("VX5",!Found())
			VX5->VX5_FILIAL := cFilVX5
			VX5->VX5_CHAVE  := aVX5[ni,1]
			VX5->VX5_CODIGO := left(aVX5[ni,2]+space(10),10)
			VX5->VX5_DESCRI := aVX5[ni,3]
			VX5->VX5_PROPRI := aVX5[ni,4]
		MsUnLock()
	EndIf
	If aVX5[ni,1] == "000" // Chaves das Tabelas
		aAdd(aTab,aVX5[ni,2]+'='+aVX5[ni,3])
	EndIf
Next
//
If Empty(cParTab)
	AADD(aParamBox,{2,STR0002,"",aTab,120,"!Empty(MV_PAR01)",.t.}) // Tabela
	If ParamBox(aParamBox,"",@aRet,,,,,,,,.f.)
		cVX5 := aRet[01] // Chave da Tabela escolhida
	Else
		Return()
	EndIf
Else
	cVX5 := cParTab // Tabela enviada por parametro
EndIf
//
If !Empty(cVX5)
	cCadastro := FM_SQL("SELECT VX5_DESCRI FROM "+RetSQLName("VX5")+" WHERE VX5_FILIAL='"+cFilVX5+"' AND VX5_CHAVE='000' AND VX5_CODIGO='"+left(cVX5+space(10),10)+"' AND D_E_L_E_T_=' '")
	DbSelectArea("VX5")
	DbGoTop()
	mBrowse( 6, 1,22,75,"VX5",,,,,,,,,,,,,,(" VX5_CHAVE='"+cVX5+"' "))
	DbSelectArea("VX5")
EndIf
//
If Empty(cParTab)
	OFIOA560() // Chamar tela novamente
EndIf
//
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOA560I ³ Autor ³ Andre Luis Almeida               ³ Data ³ 04/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Incluir VX5                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOA560I()
Local cFilVX5   := xFilial("VX5")
Local cCod      := space(10)
Local cDesc     := space(200)
Local aRet      := {}
Local aParamBox := {}

If cVX5 $ cTabBloq
	MsgStop(STR0027) // Nao e possivel incluir registros na tabela selecionada
	Return
EndIf

AADD(aParamBox,{1,STR0003,cCod,"@!","!Empty(MV_PAR01)","",".t.",50,.t.}) // Codigo
AADD(aParamBox,{1,STR0004,cDesc,"@!","!Empty(MV_PAR02)","",".t.",110,.t.}) // Descricao
If ParamBox(aParamBox,"",@aRet,,,,,,,,.f.)
	cCod  := aRet[01] // Codigo
	cDesc := aRet[02] // Descricao
	If FM_SQL("SELECT R_E_C_N_O_ FROM "+RetSQLName("VX5")+" WHERE VX5_FILIAL='"+cFilVX5+"' AND VX5_CHAVE='"+cVX5+"' AND VX5_CODIGO='"+cCod+"' AND D_E_L_E_T_=' '") <= 0
		DbSelectArea("VX5")
		RecLock("VX5",.t.)
	    	VX5->VX5_FILIAL := cFilVX5
			VX5->VX5_CHAVE  := cVX5
			VX5->VX5_CODIGO := cCod
			VX5->VX5_DESCRI := cDesc
			VX5->VX5_PROPRI := "U"
		MsUnLock()
	Else
		MsgAlert(STR0006,STR0005) // Código informado ja existente! Impossivel Incluir!  / Atenção
	EndIf
EndIf
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOA560A ³ Autor ³ Andre Luis Almeida               ³ Data ³ 04/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Alterar VX5                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOA560A()
Local cCod      := ""
Local cDesc     := ""
Local aRet      := {}
Local aParamBox := {}
If VX5->VX5_PROPRI == "U"
	cCod  := VX5->VX5_CODIGO
	cDesc := VX5->VX5_DESCRI
	AADD(aParamBox,{1,STR0003,cCod,"@!","!Empty(MV_PAR01)","",".f.",50,.t.}) // Codigo
	AADD(aParamBox,{1,STR0004,cDesc,"@!","!Empty(MV_PAR02)","",".t.",110,.t.}) // Descricao
	If ParamBox(aParamBox,"",@aRet,,,,,,,,.f.)
		cDesc := aRet[02] // Descricao
		If !Empty(cDesc)
			DbSelectArea("VX5")
			RecLock("VX5",.f.)
				VX5->VX5_DESCRI := cDesc
			MsUnLock()
		EndIf
	EndIf
Else
	MsgStop(STR0007,STR0005) // Registro padrão do sistema. Impossivel Alterar! / Atenção
EndIf
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOA560E ³ Autor ³ Andre Luis Almeida               ³ Data ³ 04/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Excluir VX5                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOA560E()
Local cCod      := ""
Local cDesc     := ""
Local aRet      := {}
Local aParamBox := {}
If VX5->VX5_PROPRI == "U"
	cCod  := VX5->VX5_CODIGO
	cDesc := VX5->VX5_DESCRI
	AADD(aParamBox,{1,STR0003,cCod,"@!","","",".f.",50,.t.}) // Codigo
	AADD(aParamBox,{1,STR0004,cDesc,"@!","","",".F.",110,.t.}) // Descricao
	If ParamBox(aParamBox,"",@aRet,,,,,,,,.f.)
		DbSelectArea("VX5")
		RecLock("VX5",.f.,.t.)
			VX5->(dbDelete())
		MsUnLock()
	EndIf
Else
	MsgStop(STR0008,STR0005) // Registro padrão do sistema. Impossivel Excluir! / Atencao
EndIf
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOA560CB ³ Autor ³ Rubens Takahashi                ³ Data ³ 04/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao auxiliar para criar opção em um Combo                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOA560CB(cChave, nTamChave)

Local cSQL
Local cRetorno := ""
Local cAliasVX5 := "TVX5"
Local cArea := GetArea()

cSQL := "SELECT VX5_CODIGO, VX5_DESCRI"
cSQL +=  " FROM " + RetSQLName("VX5") + " VX5"
cSQL += " WHERE VX5_FILIAL = '" + xFilial("VX5") + "'"
cSQL +=   " AND VX5_CHAVE  = '" + cChave + "'"
cSQL +=   " AND D_E_L_E_T_ = ' '"
cSQL += " ORDER BY VX5_CODIGO"
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSQL ), cAliasVX5, .F., .T. )
While !((cAliasVX5)->(Eof()))
	cRetorno += Left((cAliasVX5)->VX5_CODIGO,nTamChave) + "=" + AllTrim((cAliasVX5)->VX5_DESCRI) + ";"
	(cAliasVX5)->(dbSkip())
End
If !Empty(cRetorno)
	cRetorno := Left(cRetorno,Len(cRetorno)-1)
EndIf

(cAliasVX5)->(dbCloseArea())
RestArea( cArea )

Return cRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOA560DS ³ Autor ³ Rubens Takahashi                ³ Data ³ 04/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao auxiliar para retornar a descricao                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOA560DS(cTabela,cCodigo)

Return (FM_SQL("SELECT VX5_DESCRI FROM " + RetSQLName("VX5") + " WHERE VX5_FILIAL = '" + xFilial("VX5") + "' AND VX5_CHAVE = '" + cTabela + "' AND VX5_CODIGO = '" + cCodigo + "' AND D_E_L_E_T_ = ' '"))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOA560VL ³ Autor ³ Rubens Takahashi                ³ Data ³ 24/02/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao auxiliar para retornar se existe a chave digitada e grava a     ³±±
±±³          ³ descricao em uma variavel enviada por parametro                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOA560VL(cTabela,cCodigo,cCpoDescri,lExibeMsg)

Local cSQL
Local cAliasVX5 := "TVX5"
Local lRetorno := .f.

Default lExibeMsg := .t.

cSQL := "SELECT VX5_DESCRI "
cSQL +=  " FROM " + RetSQLName("VX5")
cSQL += " WHERE VX5_FILIAL = '" + xFilial("VX5") + "'"
cSQL +=   " AND VX5_CHAVE = '" + cTabela + "'"
cSQL +=   " AND VX5_CODIGO = '" + cCodigo + "'"
cSQL +=   " AND D_E_L_E_T_ = ' '"
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSQL ), cAliasVX5 , .F., .T. )
If !(cAliasVX5)->(Eof())
	lRetorno := .t.
	If cCpoDescri <> NIL
		cCpoDescri := (cAliasVX5)->VX5_DESCRI
	EndIf
Else
	If lExibeMsg
		HELP(" ",1,"REGNOIS",,STR0002 + ": " + cTabela + CHR(13) + CHR(10) + STR0003 + ": " + cCodigo,4,1)
	EndIf
	If cCpoDescri <> NIL
		cCpoDescri := Space(TamSX3("VX5_DESCRI")[1])
	EndIf
End
(cAliasVX5)->(dbCloseArea())

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOA560FL ³ Autor ³ Rubens Takahashi                ³ Data ³ 04/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao auxiliar para filtrar Consulta Padrao                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOA560FL(cFiltro,cFilVX5)

Local lRetorno := .f.

Default cFiltro := ReadVar()
Default cFilVX5 := ""

Private cFiltroVX5 := cFilVX5

If Empty(cFiltroVX5)
	Do Case
		Case cFiltro == "M->VMY_MKTCOD"
			cFiltroVX5 := "007"
		Case cFiltro == "M->VMY_CTYPE"
			cFiltroVX5 := "004"
		Case AllTrim(cFiltro) $ "M->VMY_UN1/M->VMY_UN2/M->VMB_UNIMED/M->VMB_UNUSPC"
			cFiltroVX5 := "005"
		Case cFiltro == "M->VMB_TIPGAR"
			cFiltroVX5 := "006"
		Case cFiltro == "M->VMB_SUBGAR"
			cFiltroVX5 := "010"
		Case cFiltro == "M->VMB_APLICA"
			cFiltroVX5 := IIF(M->VMB_TIPGAR="ZZBT","008","009")
		Case cFiltro == "M->VMB_FALHA"
			cFiltroVX5 := IIF(M->VMB_TIPGAR="ZZBT","024","011")
		Case cFiltro == "M->VMB_MAQPAR"
			cFiltroVX5 := "012"
		Case cFiltro == "M->VMB_TIPESP"
			cFiltroVX5 := "013"
		Case cFiltro == "M->VMB_INTSRV"
			cFiltroVX5 := "014"
		Case cFiltro == "M->VMB_TIPMAQ"
			cFiltroVX5 := "015"
		Case cFiltro == "M->VMC_TIPTRA"
			cFiltroVX5 := "017"
		Case cFiltro == "M->VMC_CODMAT"
			cFiltroVX5 := "022"
		Case cFiltro == "M->VDL_PERFIL"
			cFiltroVX5 := "025"
		Case cFiltro == "M->VDM_CAMPOP" .or. cFiltro == "M->VDY_CAMPOP"
			cFiltroVX5 := "026"
		Case cFiltro == "M->VDM_TIPMID" .or. cFiltro == "M->VS1_TIPMID"
			cFiltroVX5 := "027"
		Case cFiltro == "M->VDM_FASFIN"
			cFiltroVX5 := "031"
		Case cFiltro == "M->VDM_LINCRE"
			cFiltroVX5 := "032"
		Case cFiltro == "M->VCF_CODSEG"
			cFiltroVX5 := "033"
		Case cFiltro == "M->A1_SATIV5" .or. cFiltro == "M->A1_SATIV6" .or. cFiltro == "M->A1_SATIV7" .or. cFiltro == "M->A1_SATIV8"
			cFiltroVX5 := "033"
		Case cFiltro == "M->VST_CODFAL"
			cFiltroVX5 := "034"
		Case cFiltro == "M->VER_AGRUPA"
			cFiltroVX5 := "035"
		Case cFiltro == "M->VG6_TPCUST"
			cFiltroVX5 := "038"
		Case cFiltro == "M->VGH_CGAR"
			cFiltroVX5 := "042"
		Case cFiltro == "M->VGH_TIPREC"
			cFiltroVX5 := "041"
		Case cFiltro == "M->VGH_FALHA"
			cFiltroVX5 := "040"
		Case cFiltro == "M->VDM_DECVDA"
			cFiltroVX5 := "044"
		Case cFiltro == "M->VQQ_CMPMOT"
			cFiltroVX5 := "045"

		OtherWise // CUSTOMIZADO
			If ExistBlock("OF560VX5")
				cFiltroVX5 := ExecBlock("OF560VX5",.f.,.f.,{ "2" , cFiltro }) // 2 = Qual tabela VX5 deve ser utilizada no F3 de um determinado campo ?
			EndIf
	EndCase
EndIf

dbSelectArea("VX5")
lRetorno := ConPad1( , , , "VX5AUX" , , , .F. )

Return lRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MenuDef  ³ Autor ³ Andre Luis Almeida                ³ Data ³ 04/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Menu (AROTINA)                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := {}
aRotina := {{ STR0009 ,"AxPesqui" ,0,1},;	// Pesquisar
			{ STR0010 ,"AxVisual" ,0,2},;	// Visualizar
			{ STR0011 ,"OFIOA560I" ,0,3},;	// Incluir
			{ STR0012 ,"OFIOA560A" ,0,4},;	// Alterar
			{ STR0013 ,"OFIOA560E" ,0,5}}	// Excluir
Return aRotina
