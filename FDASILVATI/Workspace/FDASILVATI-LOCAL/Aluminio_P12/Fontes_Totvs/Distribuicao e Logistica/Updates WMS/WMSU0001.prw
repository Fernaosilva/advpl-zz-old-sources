#Include 'Protheus.ch' 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0001()
Local aRet := { {}, {}, {}, {}, {}, {}, {}, {}, {}, {} }

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - Array com os dados SX2
//-- aRet[02] - Array com os dados SIX
//-- aRet[03] - Array com os dados SX3
//-- aRet[04] - Array com os dados SX5
//-- aRet[05] - Array com os dados SX7
//-- aRet[06] - Array com os dados SX9
//-- aRet[07] - Array com os dados SXA
//-- aRet[08] - Array com os dados SXB
//-- aRet[09] - Array com os dados SX6
//-- aRet[10] - Array com as rotina pós Update

aRet[01] := UpdAtuSX2()
aRet[02] := UpdAtuSIX()
aRet[03] := UpdAtuSX3()
//aRet[04] := UpdAtuSX5()
aRet[05] := UpdAtuSX7()
//aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
//aRet[08] := UpdAtuSXB()
aRet[09] := UpdAtuSX6()
aRet[10] := UpdAtuRot()

Return( aRet )

//--------------------------------------------------------------------
// Função de validação do update de dicionários para compatibilização
//--------------------------------------------------------------------
Static Function UpdGetInfo()
Local aRet := {}

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - (C) Nome da Function
//-- aRet[02] - (C) Descritivo do Update
//-- aRet[03] - (C) Numero do Chamado
//-- aRet[04] - (C) Update pré-requisito
//-- aRet[05] - (A) Array contendo o Help 
AAdd( aRet, 'WMSU0001')
AAdd( aRet, 'Criação da tabela DCQ (Regras para Convocação WMS)')
AAdd( aRet, 'Sem Chamado')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Criação da tabela DCQ",;
				  "Criação do parâmetro MV_WMSNREG"};
				})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX2 - Arquivos
//--------------------------------------------------------------------
Static Function UpdAtuSX2()
Local aSX2  := {}
Local cPath := ""
Local cNome := ""

SX2->(DbSetOrder(1))
SX2->(DbGoTop())
cPath := Iif( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cNome := Substr(SX2->X2_ARQUIVO,4)

If !SX2->(DbSeek('DCQ'))
	AAdd(aSX2,{ 'DCQ',;                       //Chave
					cPath,;                       //Path
					'DCQ'+cNome,;                 //Nome do Arquivo
					'REGRA P/CONVOCACAO WMS',;    //Nome Português
					'REGRA P/CONVOCACAO WMS',;    //Nome Espanhol
					'REGRA P/CONVOCACAO WMS',;    //Nome Inglês
					0,;                           //Delete
					'C',;                         //Modo - (C)Compartilhado ou (E)Exclusivo
					'',;                          //TTS
					'',;                          //Rotina
					'N',;                         //Pyme
					Nil,;                         //Unico
					'E',;                         //Modo Empresa
					'E',;                         //Modo Unidade
					42})                          //Módulo
EndIf

Return (aSX2)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3     := {}
Local cReserv  := ''
Local cUsado   := ''
Local n1Cnt    := 0

DbSelectArea('SX3')
SX3->(DbSetOrder(2))

//--Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek('B1_GRUPO'))
	For n1Cnt := 1 To SX3->(FCount())
		If 'X3_RESERV' $ SX3->(FieldName(n1Cnt))
			cReserv := SX3->(FieldGet(n1Cnt))
		EndIf
		If 'X3_USADO'  $ SX3->(FieldName(n1Cnt))
			cUsado  := SX3->(FieldGet(n1Cnt))
		EndIf
	Next
EndIf

aEstrutSX3 := {"X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO" , "X3_TITSPA" ,;
					"X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO",;
					"X3_F3"     , "X3_NIVEL"  , "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" ,;
					"X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", "X3_PICTVAR", "X3_WHEN"   ,;
					"X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   , "X3_ORTOGRA", "X3_IDXFLD"}

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;        //Arquivo
				'01',;                  //Ordem
				'DCQ_FILIAL',;          //Campo
				'C',;                   //Tipo
				2,;                     //Tamanho
				0,;                     //Decimal
				'Filial',;              //Titulo
				'Sucursal',;            //Titulo SPA
				'Branch',;              //Titulo ENG
				'Filial do Sistema',;   //Descricao
				'Sucursal',;            //Descricao SPA
				'Branch of the system.',; //Descricao ENG
				'@!',;                  //Picture
				'',;                    //VALID
				Replicate(Chr(128),15),;//USADO
				'',;                    //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				Chr(254) + Chr(192),;   //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'',;                    //PROPRI
				'N',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'02',;                  //Ordem
				'DCQ_TPREGR',;          //Campo
				'C',;                   //Tipo
				1,;                     //Tamanho
				0,;                     //Decimal
				'Tipo Regra',;          //Titulo
				'Tipo Regra',;          //Titulo SPA
				'Tipo Regra',;          //Titulo ENG
				'Tipo Regra',;          //Descricao
				'Tipo Regra',;          //Descricao SPA
				'Tipo Regra',;          //Descricao ENG
				'@!',;                  //Picture
				'Pertence("12")',;      //VALID
				cUsado,;                //USADO
				'"1"',;                 //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'N',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'1=Limitacao;2=Sequencia',; //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'03',;                  //Ordem
				'DCQ_STATUS',;          //Campo
				'C',;                   //Tipo
				1,;                     //Tamanho
				0,;                     //Decimal
				'Status',;              //Titulo
				'Estatus',;             //Titulo SPA
				'Status',;              //Titulo ENG
				'Status',;              //Descricao
				'Estatus',;             //Descricao SPA
				'Status',;              //Descricao ENG
				'@!',;                  //Picture
				'Pertence("12")',;      //VALID
				cUsado,;                //USADO
				'"1"',;                 //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'N',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'1=Ativo;2=Inativo',;   //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'04',;                  //Ordem
				'DCQ_LOCAL',;           //Campo
				'C',;                   //Tipo
				2,;                     //Tamanho
				0,;                     //Decimal
				'Armazem',;             //Titulo
				'Deposito',;            //Titulo SPA
				'Warehouse',;           //Titulo ENG
				'Armazem',;             //Descricao
				'Deposito',;            //Descricao SPA
				'Standard Warehouse',;  //Descricao ENG
				'@!',;                  //Picture
				'NaoVazio()',;          //VALID
				cUsado,;                //USADO
				'"01"',;                //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'05',;                  //Ordem
				'DCQ_CODFUN',;          //Campo
				'C',;                   //Tipo
				6,;                     //Tamanho
				0,;                     //Decimal
				'Funcionario',;         //Titulo
				'Empleado',;            //Titulo SPA
				'Employee',;            //Titulo ENG
				'Codigo do Funcionario',;  //Descricao
				'Codigo del Empleado',; //Descricao SPA
				'Employee Code',;       //Descricao ENG
				'@!',;                  //Picture
				'ExistCpo("DCD")',;     //VALID
				cUsado,;                //USADO
				'',;                    //RELACAO
				'DCD',;                 //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'S',;                   //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'M->DCQ_TPREGR=="1"',;                    //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'06',;                  //Ordem
				'DCQ_NOMFUN',;          //Campo
				'C',;                   //Tipo
				30,;                    //Tamanho
				0,;                     //Decimal
				'Nome',;                //Titulo
				'Nombre',;              //Titulo SPA
				'Name',;                //Titulo ENG
				'Nome do Funcionario',; //Descricao
				'Nombre del Empleado',; //Descricao SPA
				'Employee Name',;       //Descricao ENG
				'@!',;                  //Picture
				'',;                    //VALID
				cUsado,;                //USADO
				'Iif(Inclui,"",Posicione("DCD",1,xFilial("DCD")+DCQ->DCQ_CODFUN,"DCD_NOMFUN"))',;   //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'V',;                   //VISUAL
				'V',;                   //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'Posicione("DCD",1,xFilial("DCD")+DCQ->DCQ_CODFUN,"DCD_NOMFUN")',;   //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'07',;                  //Ordem
				'DCQ_CODZON',;          //Campo
				'C',;                   //Tipo
				6,;                     //Tamanho
				0,;                     //Decimal
				'Codigo Zona',;         //Titulo
				'Codigo Zona',;         //Titulo SPA
				'Area Code',;           //Titulo ENG
				'Codigo da Zona',;      //Descricao
				'Codigo de la Zona',;   //Descricao SPA
				'Area Code',;           //Descricao ENG
				'999999',;              //Picture
				'Vazio().Or.ExistCpo("DC4")',;      //VALID
				cUsado,;                //USADO
				'',;                    //RELACAO
				'DC4',;                 //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'S',;                   //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'M->DCQ_TPREGR=="1"',;  //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'08',;                  //Ordem
				'DCQ_DESZON',;          //Campo
				'C',;                   //Tipo
				20,;                    //Tamanho
				0,;                     //Decimal
				'Descr. Zona',;         //Titulo
				'Descr. Zona',;         //Titulo SPA
				'Area Desc.',;          //Titulo ENG
				'Descricao da Zona',;   //Descricao
				'Descripcion de la Zona',; //Descricao SPA
				'Area Description',;    //Descricao ENG
				'@!',;                  //Picture
				'',;                    //VALID
				cUsado,;                //USADO
				'Iif(Inclui,"",Posicione("DC4",1,xFilial("DC4")+DCQ->DCQ_CODZON,"DC4_DESZON"))',; //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'V',;                   //VISUAL
				'V',;                   //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'Posicione("DC4",1,xFilial("DC4")+DCQ->DCQ_CODZON,"DC4_DESZON")',; //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'09',;                  //Ordem
				'DCQ_SERVIC',;          //Campo
				'C',;                   //Tipo
				3,;                     //Tamanho
				0,;                     //Decimal
				'Cod. Servico',;        //Titulo
				'Cod.Servicio',;        //Titulo SPA
				'Service Code',;        //Titulo ENG
				'Codigo do Servico',;   //Descricao
				'Codigo del Servicio',; //Descricao SPA
				'Service Code',;        //Descricao ENG
				'999',;                 //Picture
				'Vazio().Or.ExistCpo("DC5")',; //VALID
				cUsado,;                //USADO
				'',;                    //RELACAO
				'DC5',;                 //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'S',;                   //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'10',;                  //Ordem
				'DCQ_DESSER',;          //Campo
				'C',;                   //Tipo
				30,;                    //Tamanho
				0,;                     //Decimal
				'Desc.Servico',;        //Titulo
				'Desc.Servic.',;        //Titulo SPA
				'Service Desc',;        //Titulo ENG
				'Descricao do Servico',;//Descricao
				'Descripcion del servicio',;  //Descricao SPA
				'Service Description',; //Descricao ENG
				'@!',;                  //Picture
				'',;                    //VALID
				cUsado,;                //USADO
				'Iif(Inclui,"",Tabela("L4",DCQ->DCQ_SERVIC,.F.))',; //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'V',;                   //VISUAL
				'V',;                   //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'Tabela("L4",DCQ->DCQ_SERVIC,.F.)',; //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'11',;                  //Ordem
				'DCQ_TAREFA',;          //Campo
				'C',;                   //Tipo
				3,;                     //Tamanho
				0,;                     //Decimal
				'Cod.Tarefa',;          //Titulo
				'Cod.Tarea',;           //Titulo SPA
				'Task Code',;           //Titulo ENG
				'Codigo da Tarefa',;    //Descricao
				'Codigo del Tarea',;    //Descricao SPA
				'Task Code',;           //Descricao ENG
				'@!',;                  //Picture
				'Vazio().Or.ExistCpo("DC6")',; //VALID
				cUsado,;                //USADO
				'',;                    //RELACAO
				'DC6',;                 //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'S',;                   //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                     //Arquivo
				'12',;                      //Ordem
				'DCQ_DESTAR',;              //Campo
				'C',;                       //Tipo
				30,;                        //Tamanho
				0,;                         //Decimal
				'Desc.Tarefa',;             //Titulo
				'Desc.Tarea',;              //Titulo SPA
				'Task Descr.',;             //Titulo ENG
				'Descricao da Tarefa',;     //Descricao
				'Descripcion de la Tarea',; //Descricao SPA
				'Task Description',;        //Descricao ENG
				'@!',;                      //Picture
				'',;                        //VALID
				cUsado,;                    //USADO
				'Iif(Inclui,"",Tabela("L2",DCQ->DCQ_TAREFA,.F.))',; //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'V',;                   //VISUAL
				'V',;                   //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'Tabela("L2",DCQ->DCQ_TAREFA,.F.)',; //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'13',;                  //Ordem
				'DCQ_ATIVID',;          //Campo
				'C',;                   //Tipo
				3,;                     //Tamanho
				0,;                     //Decimal
				'Cod.Atividad',;        //Titulo
				'Cod.Activid.',;        //Titulo SPA
				'Activ. Code',;         //Titulo ENG
				'Codigo da Atividade',; //Descricao
				'Codigo de Actividad',; //Descricao SPA
				'Activity Code',;       //Descricao ENG
				'@!',;                  //Picture
				'Vazio().Or.ExistCpo("SX5","L3"+M->DCQ_ATIVID)',; //VALID
				cUsado,;                //USADO
				'',;                    //RELACAO
				'L3',;                  //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'S',;                   //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                      //Arquivo
				'14',;                       //Ordem
				'DCQ_DESATI',;               //Campo
				'C',;                        //Tipo
				30,;                         //Tamanho
				0,;                          //Decimal
				'Desc.Ativid.',;             //Titulo
				'Dsc.Activid.',;             //Titulo SPA
				'Act.Desc.',;                //Titulo ENG
				'Descricao da Atividade',;   //Descricao
				'Descripcion de Actividad',; //Descricao SPA
				'Activity Description',;     //Descricao ENG
				'@!',;                       //Picture
				'',;                         //VALID
				cUsado,;                     //USADO
				'Iif(Inclui,"",Tabela("L3",DCQ->DCQ_ATIVID,.F.))',; //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'V',;                   //VISUAL
				'V',;                   //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'Tabela("L3",DCQ->DCQ_ATIVID,.F.)',; //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'15',;                  //Ordem
				'DCQ_ENDINI',;          //Campo
				'C',;                   //Tipo
				15,;                    //Tamanho
				0,;                     //Decimal
				'Endereco De',;         //Titulo
				'Endereco De',;         //Titulo SPA
				'Endereco De',;         //Titulo ENG
				'Endereco Inicial',;    //Descricao
				'Endereco Inicial',;    //Descricao SPA
				'Endereco Inicial',;    //Descricao ENG
				'@!',;                  //Picture
				'Vazio().Or.WmsA350Vld()',; //VALID
				cUsado,;                //USADO
				'',;                    //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'16',;                  //Ordem
				'DCQ_ENDFIM',;          //Campo
				'C',;                   //Tipo
				15,;                    //Tamanho
				0,;                     //Decimal
				'Endereco Ate',;        //Titulo
				'Endereco Ate',;        //Titulo SPA
				'Endereco Ate',;        //Titulo ENG
				'Endereco Final',;      //Descricao
				'Endereco Final',;      //Descricao SPA
				'Endereco Final',;      //Descricao ENG
				'@!',;                  //Picture
				'Vazio().Or.WmsA350Vld()',; //VALID
				cUsado,;                //USADO
				'',;                    //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME


//-- DCQ_PRIORI

AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'17',;                  //Ordem
				'DCQ_PRIORI',;          //Campo
				'C',;                   //Tipo
				2,;                     //Tamanho
				0,;                     //Decimal
				'Prioridade',;          //Titulo
				'Prioridade',;          //Titulo SPA
				'Prioridade',;          //Titulo ENG
				'Prioridade',;          //Descricao
				'Prioridade',;          //Descricao SPA
				'Prioridade',;          //Descricao ENG
				'@!',;                  //Picture
				'',;                    //VALID
				cUsado,;                //USADO
				'"01"',;                //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'M->DCQ_TPREGR=="2"',;  //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME
//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'18',;                  //Ordem
				'DCQ_RESEND',;          //Campo
				'C',;                   //Tipo
				1,;                     //Tamanho
				0,;                     //Decimal
				'Reserva End.',;        //Titulo
				'Reserva End.',;        //Titulo SPA
				'Reserva End.',;        //Titulo ENG
				'Reserva Endereco',;    //Descricao
				'Reserva Endereco',;    //Descricao SPA
				'Reserva Endereco',;    //Descricao ENG
				'@!',;                  //Picture
				'Pertence("12")',;      //VALID
				cUsado,;                //USADO
				'"2"',;                 //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'N',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'1=Sim;2=Nao',;         //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'M->DCQ_TPREGR=="1"',;  //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'19',;                  //Ordem
				'DCQ_LIBEND',;          //Campo
				'C',;                   //Tipo
				1,;                     //Tamanho
				0,;                     //Decimal
				'Libera End.',;         //Titulo
				'Libera End.',;         //Titulo SPA
				'Libera End.',;         //Titulo ENG
				'Libera Endereco',;     //Descricao
				'Libera Endereco',;     //Descricao SPA
				'Libera Endereco',;     //Descricao ENG
				'@!',;                  //Picture
				'Pertence("123")',;     //VALID
				cUsado,;                //USADO
				'"1"',;                 //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'N',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'1=Sempre;2=Final;3=Via Coletor',; //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'M->DCQ_TPREGR=="1"',;  //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCD
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'20',;                  //Ordem
				'DCQ_LOCALI',;          //Campo
				'C',;                   //Tipo
				15,;                    //Tamanho
				0,;                     //Decimal
				'Reservado',;           //Titulo
				'Reservado',;           //Titulo SPA
				'Reservado',;           //Titulo ENG
				'Endereco Reservado',;  //Descricao
				'Endereco Reservado',;  //Descricao SPA
				'Endereco Reservado',;  //Descricao ENG
				'@!',;                  //Picture
				'',;                    //VALID
				cUsado,;                //USADO
				'',;                    //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'N',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'M->DCQ_TPREGR=="1"',;  //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCD
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
			'21',;                     //Ordem
				'DCQ_CARGA',;           //Campo
				'C',;                   //Tipo
				27,;                    //Tamanho
				0,;                     //Decimal
				'Carga',;               //Titulo
				'Carga',;               //Titulo SPA
				'Carga',;               //Titulo ENG
				'Carga',;               //Descricao
				'Carga',;               //Descricao SPA
				'Carga',;               //Descricao ENG
				'@!',;                  //Picture
				'',;                    //VALID
				cUsado,;                //USADO
				'',;                    //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'N',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'',;                    //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'',;                    //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                 //Arquivo
				'22',;                  //Ordem
				'DCQ_ORDEM',;           //Campo
				'C',;                   //Tipo
				1,;                     //Tamanho
				0,;                     //Decimal
				'Ordem',;               //Titulo
				'Ordem',;               //Titulo SPA
				'Ordem',;               //Titulo ENG
				'Ordem',;               //Descricao
				'Ordem',;               //Descricao SPA
				'Ordem',;               //Descricao ENG
				'@!',;                  //Picture
				'Pertence("12")',;      //VALID
				cUsado,;                //USADO
				'"1"',;                 //RELACAO
				'',;                    //F3
				1,;                     //NIVEL
				cReserv,;               //RESERV
				'',;                    //CHECK
				'',;                    //TRIGGER
				'S',;                   //PROPRI
				'S',;                   //BROWSE
				'',;                    //VISUAL
				'',;                    //CONTEXT
				'',;                    //OBRIGAT
				'',;                    //VLDUSER
				'1=Crescente;2=Decrescente',; //CBOX
				'',;                    //CBOX SPA
				'',;                    //CBOX ENG
				'',;                    //PICTVAR
				'M->DCQ_TPREGR=="2"',;  //WHEN
				'',;                    //INIBRW
				'',;                    //SXG
				'',;                    //FOLDER
				'N'})                   //PYME

//-- Criacao de novos campos na tabela DCQ
AAdd(aSX3,{ 'DCQ',;                       //Arquivo
				'23',;                        //Ordem
				'DCQ_DOCEXC',;                //Campo
				'C',;                         //Tipo
				1,;                           //Tamanho
				0,;                           //Decimal
				'Doc Exclusivo',;             //Titulo
				'Doc. Exclus.',;              //Titulo SPA
				'Excl. Doc.',;                //Titulo ENG
				'Docto Exclusivo Operador',;  //Descricao
				'Doc. exclusivo operador',;   //Descricao SPA
				'Operator Exclusive Doc.',;   //Descricao ENG
				'@!',;                        //Picture
				'Pertence("12")',;            //VALID
				cUsado,;                      //USADO
				'"2"',;                       //RELACAO
				'',;                          //F3
				1,;                           //NIVEL
				cReserv,;                     //RESERV
				'',;                          //CHECK
				'',;                          //TRIGGER
				'S',;                         //PROPRI
				'N',;                         //BROWSE
				'',;                          //VISUAL
				'',;                          //CONTEXT
				'',;                          //OBRIGAT
				'',;                          //VLDUSER
				'1=Sim;2=Nao',;               //CBOX
				'1=Si;2=No',;                 //CBOX SPA
				'1=Yes;2=No',;                //CBOX ENG
				'',;                          //PICTVAR
				'M->DCQ_TPREGR=="1"',;        //WHEN
				'',;                          //INIBRW
				'',;                          //SXG
				'',;                          //FOLDER
				'N'})                         //PYME

Return (aSX3)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX7 - Gatilhos
//--------------------------------------------------------------------
Static Function UpdAtuSX7()
Local aSX7   := {}

AAdd(aSX7,{ 'DCQ_CODFUN',;       //Campo
				'001',;              //Sequencia
				'DCD->DCD_NOMFUN',;  //Regra
				'DCQ_NOMFUN',;       //Campo Dominio
				'P',;                //Tipo
				'S',;                //Posiciona?
				'DCD',;              //Alias
				1,;                  //Ordem do Indice
				'xFilial("DCD")+M->DCQ_CODFUN',; //Chave
				'S',;                //Proprietario
				'!Empty(M->DCQ_CODFUN)'}) //Condicao


AAdd(aSX7,{ 'DCQ_CODZON',;       //Campo
				'001',;              //Sequencia
				'DC4->DC4_DESZON',;  //Regra
				'DCQ_DESZON',;       //Campo Dominio
				'P',;                //Tipo
				'S',;                //Posiciona?
				'DC4',;              //Alias
				1,;                  //Ordem do Indice
				'xFilial("DC4")+M->DCQ_CODZON',; //Chave
				'S',;                //Proprietario
				'!Empty(M->DCQ_CODZON)'}) //Condicao


AAdd(aSX7,{ 'DCQ_SERVIC',;       //Campo
				'001',;              //Sequencia
				'SX5->X5_DESCRI',;   //Regra
				'DCQ_DESSER',;       //Campo Dominio
				'P',;                //Tipo
				'S',;                //Posiciona?
				'SX5',;              //Alias
				1,;                  //Ordem do Indice
				'xFilial("SX5")+"L4"+M->DCQ_SERVIC',; //Chave
				'S',;                //Proprietario
				'!Empty(M->DCQ_SERVIC)'}) //Condicao

AAdd(aSX7,{ 'DCQ_TAREFA',;       //Campo
				'001',;              //Sequencia
				'SX5->X5_DESCRI',;   //Regra
				'DCQ_DESTAR',;       //Campo Dominio
				'P',;                //Tipo
				'S',;                //Posiciona?
				'SX5',;              //Alias
				1,;                  //Ordem do Indice
				'xFilial("SX5")+"L2"+M->DCQ_TAREFA',; //Chave
				'S',;                //Proprietario
				'!Empty(M->DCQ_TAREFA)'}) //Condicao

AAdd(aSX7,{ 'DCQ_ATIVID',;       //Campo
				'001',;              //Sequencia
				'SX5->X5_DESCRI',;   //Regra
				'DCQ_DESATI',;       //Campo Dominio
				'P',;                //Tipo
				'S',;                //Posiciona?
				'SX5',;              //Alias
				1,;                  //Ordem do Indice
				'xFilial("SX5")+"L3"+M->DCQ_ATIVID',; //Chave
				'S',;                //Proprietario
				'!Empty(M->DCQ_ATIVID)'}) //Condicao

Return (aSX7)

//--------------------------------------------------------------------
// Função de processamento da gravação do SIX - Indices
//--------------------------------------------------------------------
Static Function UpdAtuSIX()
Local aSix := {}

//-- Criando novos indices para o arquivo DCQ
AAdd(aSIX,{ 'DCQ',;         //Indice
				'1',;          //Ordem
				'DCQ_FILIAL+DCQ_TPREGR+DCQ_STATUS+DCQ_LOCAL+DCQ_CODFUN+DCQ_CODZON+DCQ_SERVIC+DCQ_TAREFA+DCQ_ATIVID',; //Chave
				'Tp.Regra + Status + Armazem + Funcionario + Zona + Servico + Tarefa + Atividade',;                   //Descicao Port.
				'Tp.Regra + Estatus + Deposito + Empleado + Zona + Servicio + Tarea + Actividad',;                    //Descicao Spa.
				'Tp.Regra + Status + Warehouse + Employee + Area + Service + Task + Activity',;                       //Descicao Eng.
				'S',;                                                 //Proprietario
				'',;                                                  //F3
				'',;                                                  //NickName
				'S'})                                                 //ShowPesq

//-- Criando novos indices para o arquivo DCQ
AAdd(aSIX,{ 'DCQ',;         //Indice
				'2',;          //Ordem
				'DCQ_FILIAL+DCQ_TPREGR+DCQ_STATUS+DCQ_LOCAL+DCQ_LOCALI+DCQ_CODZON+DCQ_SERVIC+DCQ_TAREFA+DCQ_ATIVID+DCQ_CODFUN',; //Chave
				'Tp.Regra + Status + Armazem + Endereco + Zona + Servico + Tarefa + Atividade + Funcionario',;                   //Descicao Port.
				'Tp.Regra + Estatus + Deposito + Ubicacion + Zona + Servicio + Tarea + Actividad + Empleado',;                   //Descicao Spa.
				'Tp.Regra + Status + Warehouse + Address + Area + Service + Task + Activity + Employee',;                        //Descicao Eng.
				'S',;                                                 //Proprietario
				'',;                                                  //F3
				'',;                                                  //NickName
				'S'})                                                 //ShowPesq

//-- Criando novos indices para o arquivo DCQ
AAdd(aSIX,{ 'DCQ',;         //Indice
				'3',;          //Ordem
				'DCQ_FILIAL+DCQ_TPREGR+DCQ_STATUS+DCQ_LOCAL+DCQ_SERVIC+DCQ_TAREFA+DCQ_ATIVID+DCQ_ENDINI+DCQ_ENDFIM',;    //Chave
				'Tp.Regra + Status + Armazem + Servico + Tarefa + Atividade',;                   //Descicao Port.
				'Tp.Regra + Estatus + Deposito + Servicio + Tarea + Actividad',;                    //Descicao Spa.
				'Tp.Regra + Status + Warehouse + Service + Task + Activity',;                       //Descicao Eng.
				'S',;                                                 //Proprietario
				'',;                                                  //F3
				'',;                                                  //NickName
				'S'})                                                 //ShowPesq

Return (aSIX)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX6 - Parâmetros
//--------------------------------------------------------------------
Static Function UpdAtuSX6()
Local aSX6 := {}

aAdd( aSX6, {'  ','MV_WMSNREG','L','Não convocar usuário, caso não possua regra','','','','','','','','','.F.','.F.','.F.','S','N'} )

Return (aSX6)

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

aAdd( aRot, {|| UpdAtuHlp()})

Return (aRot)

//--------------------------------------------------------------------
// Função para atualização do HELP do campo DCQ_DOCEXC
//--------------------------------------------------------------------
Static Function UpdAtuHlp()
Local aHlpPor := {}
Local aHlpEng := {}
Local aHlpSpa := {}
Local cTexto  := ""

oProcess:IncRegua2( "Atualizando help do campo DCQ_DOCEXC ..." )

aHlpPor := {"Execução atividade de documento ou ",  "carga exclusiva para um único operador", "de coletor RF."}
aHlpSpa := {"Ejecucion actividad de documento o",   "carga exclusiva para un unico operador", "de recolector RF."}
aHlpEng := {"Execute activity of document or load", "exclusive for a single RF collector",    "operator."}
PutHelp("PDCQ_DOCEXC",aHlpPor,aHlpEng,aHlpSpa,.T.)

cTexto := "Atualizado o help do campo " + "DCQ_DOCEXC"

Return (cTexto)
