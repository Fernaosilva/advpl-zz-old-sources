#INCLUDE "PROTHEUS.CH"
//--------------------------------------------------------------------
/*/{Protheus.doc} UPDRHDOM


@author TOTVS Protheus
@since  01/06/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function UPDRHDOM( cEmpAmb, cFilAmb )

			FSAtuSX2()
			FSAtuSX3()
			FSAtuSIX()
			FSAtuSX6()
			FSAtuSX7()
			FSAtuSXB()
			FSAtuHlp()
		
Return .T.


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  01/06/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2()
//{"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO",
//"X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODOUN","X2_MODOEMP","X2_SYSOBJ","X2_USROBJ","X2_POSLGT"}
Local cEmpr:= ""
dbSelectArea("SX2")
SX2->(dbSetOrder(1))
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
//
// Tabela RCP
//
aAdd( aSX2Cpos, { ;
	'RCP'																	, ; //X2_CHAVE
	''																		, ; //X2_PATH
	'RCP'+cEmpr															, ; //X2_ARQUIVO
	'Trajetoria de Trabalho'												, ; //X2_NOME
	'Trayectoria laboral'												, ; //X2_NOMESPA
	'Employee File'														, ; //X2_NOMEENG
	''																		, ; //X2_ROTINA
	'E'																		, ; //X2_MODO
	0																		, ; // x2_dele
	''																		, ; //X2_TTS
	''																		, ; //X2_UNICO
	'S'																		, ; //X2_PYME
	'E'																		, ; //X2_MODOUN		
	'E'																		, ; //X2_MODOEMP
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	'1'																		} ) //X2_POSLGT


Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  01/06/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3()
//
// Campos Tabela RCP
//
aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'RCP_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Funcionario'												, ; //X3_DESCRIC
	'Sucursal del Empleado'												, ; //X3_DESCSPA
	'Employee Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	'RcFilialInit()'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'RCP_MAT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Matricula'															, ; //X3_TITULO
	'Matricula'															, ; //X3_TITSPA
	'Registration'														, ; //X3_TITENG
	'Matricula do Funcionario'											, ; //X3_DESCRIC
	'Matricula del empleado'												, ; //X3_DESCSPA
	'Employee Registration'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'RcMatInit()'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'RCP_DTMOV'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt.Moviment.'														, ; //X3_TITULO
	'Fch. Movim.'															, ; //X3_TITSPA
	'Mov. Dt.'																, ; //X3_TITENG
	'Data da Movimentacao'												, ; //X3_DESCRIC
	'Fecha del Movimiento'												, ; //X3_DESCSPA
	'Movement Date'														, ; //X3_DESCENG
	'@D'																	, ; //X3_PICTURE
	'NaoVazio()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'ctod("//")'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA
aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'RCP_TPMOV'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp.Mov.IMSS'															, ; //X3_TITULO
	'Tp.Movimient'															, ; //X3_TITSPA
	'IMSS TrnvrTp'															, ; //X3_TITENG
	'Tipo de Movimiento'													, ; //X3_DESCRIC
	'Tipo de Movimiento IMSS'												, ; //X3_DESCSPA
	'IMSS Turnover Type'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("0102030405060720")'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'01=Ingreso;02=Baja Empresa;03=Alta Reg.Patr.;04=Baja Reg.Patr.;05=Modif.Sal.;06=Reingreso;20=Baja Planill', ; //X3_CBOX
	'01=Ingreso;02=Baja Empresa;03=Alta Reg.Patr.;04=Baja Reg.Patr.;05=Modif.Sal.;06=Reingreso;20=Baja Planilla', ; //X3_CBOXSPA
	'01=Ingreso;02=Baja Empresa;03=Alta Reg.Patr.;04=Baja Reg.Patr.;05=Modif.Sal.;06=Reingreso;20=Baja Planilla', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'RCP_CODRPA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Reg.Patr'														, ; //X3_TITULO
	'Cod.Reg.Patr'														, ; //X3_TITSPA
	'Emp.Reg.Code'														, ; //X3_TITENG
	'Codigo Registro Patronal'											, ; //X3_DESCRIC
	'Codigo Registro Patronal'											, ; //X3_DESCSPA
	'Employee Reg. Code'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'NaoVazio() .and. ExistCpo("RCO")'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	'SRA->RA_CODRPAT'														, ; //X3_RELACAO
	'RCO'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA
	
aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'RCP_SALDIA'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	13																		, ; //X3_TAMANHO
	6																		, ; //X3_DECIMAL
	'Sal.Diario'															, ; //X3_TITULO
	'Sal. Dia'															, ; //X3_TITSPA
	'D. Salary'																, ; //X3_TITENG
	'Salario Diario'														, ; //X3_DESCRIC
	'Sueldo Diario'															, ; //X3_DESCSPA
	'Daily Salary'															, ; //X3_DESCENG
	'999999.999999'															, ; //X3_PICTURE
	'NaoVazio()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'SRA->RA_SALDIA'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'RCP_SALMES'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Sal.Mensal'															, ; //X3_TITULO
	'Sal.Mes '														, ; //X3_TITSPA
	'M. Salary'															, ; //X3_TITENG
	'Salario Mensal'														, ; //X3_DESCRIC
	'Sueldo Mensual'														, ; //X3_DESCSPA
	'Monthly Salary'														, ; //X3_DESCENG
	'999999999.99'														, ; //X3_PICTURE
	'NaoVazio()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'SRA->RA_SALMES'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'RCP_SALDII'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Sal.Dia.Int.'														, ; //X3_TITULO
	'SDI'																	, ; //X3_TITSPA
	'D. Int. Sal.'														, ; //X3_TITENG
	'Salario Diario Integrado'											, ; //X3_DESCRIC
	'Sueldo Diario Integrado'											, ; //X3_DESCSPA
	'Daily Integrated Salary'											, ; //X3_DESCENG
	'999999999.99'														, ; //X3_PICTURE
	'NaoVazio()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	'SRA->RA_SALINT'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA


aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'RCP_SALIVC'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	6																		, ; //X3_DECIMAL
	'Sal.IVCV'																, ; //X3_TITULO
	'SDI IVCV'															, ; //X3_TITSPA
	'IVCV Sal.'															, ; //X3_TITENG
	'Salario IVCV/Infonavit'												, ; //X3_DESCRIC
	'Sueldo IVCV/Infonavit'												, ; //X3_DESCSPA
	'IVCV/Infonavit Salary'												, ; //X3_DESCENG
	'@E 99999.999999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	'SRA->RA_SALIVC'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
		'N'																	, ; //X3_IDXFLD
	''																		} ) //X3_TELA



aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'RCP_SALINS'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	13																		, ; //X3_TAMANHO
	6																		, ; //X3_DECIMAL
	'Sal.Di.In.S.'														, ; //X3_TITULO
	'SDI s/tope'														, ; //X3_TITSPA
	'Daily I. Sal'														, ; //X3_TITENG
	'Sal.Diario Int. s/ Limite'											, ; //X3_DESCRIC
	'SDI sin topar'											, ; //X3_DESCSPA
	'Daily Int. Salary w/o Lim'											, ; //X3_DESCENG
	'@E 999999.999999'														, ; //X3_PICTURE
	'NaoVazio()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	'SRA->RA_SALINS'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA


aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'RCP_TJRNDA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp.Jorn.IMSS'														, ; //X3_TITULO
	'Tp.Jorn.IMSS'														, ; //X3_TITSPA
	'IMSS W.D.Tp.'														, ; //X3_TITENG
	'Tipo de Jornada IMSS'												, ; //X3_DESCRIC
	'Tipo de Jornada IMSS'												, ; //X3_DESCSPA
	'IMSS Work. Day Type'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("0123456")'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	'SRA->RA_TJRNDA'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Sem.Completa;1=1 dia p/Sem.;2=2 dias p/Sem.;3=3 dias p/Sem.;4=4dias p/Sem.;5=5 dias p/Sem.;6=Jorn.Inf. a 8 dias', ; //X3_CBOX
	'0=Semana Completa;1=1 dia p/Sem.;2=2 dias p/Sem.;3=3 dias p/Sem.;4=4dias p/Sem.;5=5 dias p/Sem.;6=Jorn.Inf. a 8 dias', ; //X3_CBOXSPA
	'0=Full Week;1=1 day/Week;2=2 days/Week;3=3 days/Week;4=4 days/Week;5=5 days/Week;6=W.Day Lower than 8 hours', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'RCP_TEIMSS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp.Emp.IMSS'															, ; //X3_TITULO
	'Tp.Emp.IMSS'															, ; //X3_TITSPA
	'IMSS Emp.Tp.'														, ; //X3_TITENG
	'Tipo de Empregado do IMSS'											, ; //X3_DESCRIC
	'Tipo de Empleado del IMSS'											, ; //X3_DESCSPA
	'IMSS Employee Type'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("123")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	'SRA->RA_TEIMSS'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Permanente;2=Eventual;3=Construcao'								, ; //X3_CBOX
	'1=Permanente;2=Eventual;3=Construccion'							, ; //X3_CBOXSPA
	'1=Permanent;2=Temporary;3=Construction'							, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA


aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'RCP_TSIMSS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp.Sal.IMSS.'														, ; //X3_TITULO
	'Tp.Suel.IMSS'														, ; //X3_TITSPA
	'IMSS Sal. Tp'														, ; //X3_TITENG
	'Tipo de Salario IMSS'												, ; //X3_DESCRIC
	'Tipo de Sueldo IMSS'												, ; //X3_DESCSPA
	'IMSS Salary Type'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("012")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	'SRA->RA_TSIMSS'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Fixo;1=Variavel;2=Misto'											, ; //X3_CBOX
	'0=Fijo;1=Variable;2=Mixto'											, ; //X3_CBOXSPA
	'0=Fixed;1=Variable;2=Mixed'										, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'RCP_PERMOV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Per.Fol.Dt.M'														, ; //X3_TITULO
	'Periodo'														, ; //X3_TITSPA
	'Payroll Per.'														, ; //X3_TITENG
	'Per.Folha Data Movimento'											, ; //X3_DESCRIC
	'Periodo Movimiento '											, ; //X3_DESCSPA
	'Payroll Per. in Mov.Dt.'											, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'RcPeriodoInit()'														, ; //X3_RELACAO
	'RCH'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'RCP_NPGMOV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'N.Pg.Fol.Dt.'														, ; //X3_TITULO
	'NºPago.'														, ; //X3_TITSPA
	'Pay.Paym.Nbr'														, ; //X3_TITENG
	'Nr.Pag.Folha na Dt.Movto'											, ; //X3_DESCRIC
	'Nº Pago Movimiento'											, ; //X3_DESCSPA
	'Payroll Payment Number'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'RcNumPgInit()'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'RCP_CBIMSS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Causa Baixa'															, ; //X3_TITULO
	'Causa Baja'															, ; //X3_TITSPA
	'Posting'																, ; //X3_TITENG
	'Causa Baixa IMSS'													, ; //X3_DESCRIC
	'Causa Baja IMSS'														, ; //X3_DESCSPA
	'Post IMSS'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Pertence("123456")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Termino de Contrato;2=Separ.Volunt.;3=Abandono de Emprego;4=Falecimento;5=Encerramento;6=Outras', ; //X3_CBOX
	'1=Fin de Contrato;2=Separ.Volunt.;3=Abandono de Empleo;4=Fallecimiento;5=Cierre;6=Otras', ; //X3_CBOXSPA
	'1=Contract Termination;2=Volunt.Dismissal;3=Job Abandonment;4=Death;5=Closing;6=Others', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'RCP_DTIMSS'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt.Env.IMSS'															, ; //X3_TITULO
	'Fch.Env.IMSS'															, ; //X3_TITSPA
	'Send.Dt.IMSS'															, ; //X3_TITENG
	'Data de Envio ao IMSS'													, ; //X3_DESCRIC
	'Fecha de Envio al IMSS'												, ; //X3_DESCSPA
	'Sending Date to IMSS'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'ctod("//")'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'RCP_HRIMSS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Env.IMSS'															, ; //X3_TITULO
	'Hr.Env.IMSS'															, ; //X3_TITSPA
	'S. Time IMSS'														, ; //X3_TITENG
	'Hora de Envio ao IMSS'												, ; //X3_DESCRIC
	'Hora de Envio al IMSS'												, ; //X3_DESCSPA
	'Sending Time to IMSS'												, ; //X3_DESCENG
	'99:99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'RCP_CARGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cargo'																, ; //X3_TITULO
	'Cargo'																, ; //X3_TITSPA
	'Position'																, ; //X3_TITENG
	'Código Cargo'														, ; //X3_DESCRIC
	'Código Cargo'														, ; //X3_DESCSPA
	'Position Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'VAZIO() .OR. ExistCpo("SQ3")'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'SRA->RA_CARGO'														, ; //X3_RELACAO
	'SQ3'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'A'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA


aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'RCP_CC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'C de Custos'															, ; //X3_TITULO
	'C de Costo'															, ; //X3_TITSPA
	'C.Center'																, ; //X3_TITENG
	'Codigo do Centro de Custo'											, ; //X3_DESCRIC
	'Código Centro de Costo'												, ; //X3_DESCSPA
	'Cost Center Code'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'VAZIO() .OR. CTB105CC()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'SRA->RA_CC'															, ; //X3_RELACAO
	'CTT'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'004'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'RCP_CODFUN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Função'															, ; //X3_TITULO
	'Cod.Funcion'															, ; //X3_TITSPA
	'Func.Code'															, ; //X3_TITENG
	'Código Função'														, ; //X3_DESCRIC
	'Código de la Función'												, ; //X3_DESCSPA
	'Function Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'VAZIO() .OR.ExistCpo("SRJ")'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'SRA->RA_CODFUNC'														, ; //X3_RELACAO
	'SRJ'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'RCP_DEPTO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cód. Depto'															, ; //X3_TITULO
	'Cód. Depto'															, ; //X3_TITSPA
	'Dept.Code'															, ; //X3_TITENG
	'Código do Departamento'												, ; //X3_DESCRIC
	'Código del Departamento'											, ; //X3_DESCSPA
	'Depto.Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'VAZIO() .OR. EXISTCPO("SQB")'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'SRA->RA_DEPTO'														, ; //X3_RELACAO
	'SQB'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'025'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA	
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'RCP_TIPALT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Mod Sal'														, ; //X3_TITULO
	'Tipo Mod Sal'														, ; //X3_TITSPA
	'Sal.M.Tp.'															, ; //X3_TITENG
	'Tipo Mod Salario'													, ; //X3_DESCRIC
	'Tipo Mod Salario'													, ; //X3_DESCSPA
	'Sal.Mod.Type'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'VAZIO() .OR. EXISTCPO("SX5", "41" + M->RCP_TIPALT)'				, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'41'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA

aAdd( aSX3Cpos, { ;
	'RCP'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'RCP_TIPFIN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motivo Baixa'														, ; //X3_TITULO
	'Tp. Finiq'															, ; //X3_TITSPA
	'WriteOffMotv'														, ; //X3_TITENG
	'Motivo de Baixa Empresa'											, ; //X3_DESCRIC
	'Tipo de Finiquito'													, ; //X3_DESCSPA
	'Company Write-off Motive'											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'VAZIO() .OR. ValidRCC("S010",M->RCP_TIPFIN, 1,2)'				, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'S10DOM'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER	
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELAP
///
/// Campos SRA
///

aAdd( aSX3Cpos, { ;
	'SRA'																	, ; //X3_ARQUIVO
	'46'																	, ; //X3_ORDEM
	'RA_TIPOFIN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp.Quitação'															, ; //X3_TITULO
	'Tp.Finiquito'															, ; //X3_TITSPA
	'Settlem.Type'															, ; //X3_TITENG
	'Tipo Quitação'															, ; //X3_DESCRIC
	'Tipo Finiquito'														, ; //X3_DESCSPA
	'Settlement Type'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'VAZIO() .or. VALIDRCC("S010", M->RA_TIPOFIN,1,2)'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'S10DOM'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA


aAdd( aSX3Cpos, { ;
	'SRA'																	, ; //X3_ARQUIVO
	'42'																	, ; //X3_ORDEM
	'RA_FECREI'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Readmis'															, ; //X3_TITULO
	'Fecha Readm.'															, ; //X3_TITSPA
	'Reentry date'															, ; //X3_TITENG
	'Data de Readmissao'													, ; //X3_DESCRIC
	'Fecha de Readmision'													, ; //X3_DESCSPA
	'Reentry date'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Gp010ReinValid()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	'N'																		, ; //X3_IDXFLD
	''																		} ) //X3_TELA


Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  01/06/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX()

//
// Tabela RCP
//
aAdd( aSiXCpos, { ;
	'RCP'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'RCP_FILIAL+RCP_MAT+DTOS(RCP_DTMOV)+RCP_TPMOV'					, ; //CHAVE
	'Matricula + Dt.Moviment. + Tp.Mov.IMSS'							, ; //DESCRICAO
	'Matricula + Fch. Movim. + Tp.Mov.IMSS'							, ; //DESCSPA
	'Registration + Mov. Dt. + IMSS TrnvrTp'							, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSiXCpos, { ;
	'RCP'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'RCP_FILIAL+RCP_MAT+RCP_TPMOV'										, ; //CHAVE
	'Matricula + Tp.Mov.IMSS'											, ; //DESCRICAO
	'Matricula + Tp.Mov.IMSS'											, ; //DESCSPA
	'Registration + IMSS TrnvrTp'										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  01/06/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6()
//{"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2",
//"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","lAtualiza"}

aAdd( aSX6Cpos, { ;
	'  '																	, ; //X6_FIL
	'MV_SITRES'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Indica si actualizacion de situacion del empleado '				, ; //X6_DESCRIC
	'Indica si actualizacion de situacion del empleado '				, ; //X6_DSCSPA
	'Indica si actualizacion de situacion del empleado '				, ; //X6_DSCENG
	'cambiara al Aplicar Rescision 1=Si 2=No   '						, ; //X6_DESC1
	'cambiara al Aplicar Rescision 1=Si 2=No   '						, ; //X6_DSCSPA1
	'cambiara al Aplicar Rescision 1=Si 2=No   '						, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'2'																	, ; //X6_CONTEUD
	'2'																	, ; //X6_CONTSPA
	'2'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		, ; // X6_PYME
	.t. } ) 

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  01/06/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX7()
// {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
//
// Campo RA_FECAUM
//
aAdd( aSX7Cpos, { ;
	'RA_FECAUM'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'RA_FECAUM'																, ; //X7_REGRA
	'RA_DATAALT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	' '																		, ; //X7_CONDIC
	'U'																		} ) //X7_PROPRI

//
// Campo RA_FECREI
//
aAdd( aSX7Cpos, { ;
	'RA_FECREI'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'GP010RETCONT("RCH_PER",M->RA_FECREI,M->RA_PROCES)'						, ; //X7_REGRA
	'RA_PERADM'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE	
	''																		, ; //X7_CONDIC
	'U'																		} ) //X7_PROPRI

aAdd( aSX7Cpos, { ;
	'RA_FECREI'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'GP010RETCONT("RCH_NUMPAG",M->RA_FECREI,M->RA_PROCES)'					, ; //X7_REGRA
	'RA_PAGADM'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_CONDIC
	'U'																		} ) //X7_PROPRI

aAdd( aSX7Cpos, { ;
	'RA_FECREI'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'CTOD(" / / ")'														, ; //X7_REGRA
	'RA_DEMISSA'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_CONDIC
	'U'																		} ) //X7_PROPI

aAdd( aSX7Cpos, { ;
	'RA_FECREI'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'" "'																	, ; //X7_REGRA
	'RA_TIPOAFA'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_CONDIC
	'U'																		} ) //X7_PROPI
	

//
// Campo RCP_DTMOV
//
aAdd( aSX7Cpos, { ;
	'RCP_DTMOV'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'GP010RETCONT("RCH_NUMPAG",M->RCP_DTMOV,SRA->RA_PROCES)'		, ; //X7_REGRA
	'RCP_NPGMOV'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ;//X7_CONDIC
	'S'																		} ) //X7_PROPRI


aAdd( aSX7Cpos, { ;
	'RCP_DTMOV'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'GP010RETCONT("RCH_PER",M->RCP_DTMOV,SRA->RA_PROCES)'			, ; //X7_REGRA
	'RCP_PERMOV'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_CONDIC
	'S'																		} ) //X7_PROPRI


//
// Campo RCP_TIPFIN
//
aAdd( aSX7Cpos, { ;
	'RCP_TIPFIN'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'GP010RETCONT("RCH_NUMPAG",M->RCP_DTMOV,SRA->RA_PROCES)'		, ; //X7_REGRA
	'RCP_NPGMOV'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_CONDIC
	'U'																		} ) //X7_PROPRI

Return NIL
//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  20/06/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------

Static Function FSAtuSXB()
//{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
// Consulta S10DOM
//
aAdd( aSXBCpos, { ;
	'S10DOM'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXBCpos, { ;
	'S10DOM'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXBCpos, { ;
	'S10DOM'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'SUBSTR(RCC_CONTEU,1,2)'												} ) //XB_CONTEM

aAdd(aSXBCpos, { ;
	'S10DOM'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'															, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'SUBSTR(RCC_CONTEU,3,30)'											} ) //XB_CONTEM

aAdd( aSXBCpos, { ;
	'S10DOM'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SUBSTR(RCC->RCC_CONTEU,1,2)'										} ) //XB_CONTEM

aAdd( aSXBCpos, { ;
	'S10DOM'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'RCC->RCC_CODIGO == "S010"  .And. Empty(RCC->RCC_CHAVE)'		} ) //XB_CONTEM
Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  01/06/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

AutoGrLog( "Ínicio da Atualização" + " " + "Helps de Campos" + CRLF )


//
// Helps Tabela RCP
//
aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el codigo de la sucursal.' )

PutHelp( "PRCP_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_FILIAL" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la matricula del empleado' )

PutHelp( "PRCP_MAT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_MAT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la fecha de Movimiento' )

PutHelp( "PRCP_DTMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_DTMOV" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el tipo de Movimiento.' )

PutHelp( "PRCP_TPMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_TPMOV" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Infome el codigo del registro patronal' )

PutHelp( "PRCP_CODRPA", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_CODRPA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Salario Diario' )

PutHelp( "PRCP_SALDIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_SALDIA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'informe el sueldo mensual.' )

PutHelp( "PRCP_SALMES", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_SALMES" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el sueldo diario integrado' )

PutHelp( "PRCP_SALDII", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_SALDII" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el sueldo diario iVC/INFONAVIT.' )

PutHelp( "PRCP_SALIVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_SALIVC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el sueldo Diario s/ Limite.' )

PutHelp( "PRCP_SALINS", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_SALINS" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el codigo de la Jornada del' )
aAdd( aHlpSpa, 'empleado que se modifico.' )

PutHelp( "PRCP_TJRNDA", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_TJRNDA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de Empleado del IMSS' )

PutHelp( "PRCP_TEIMSS", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_TEIMSS" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el tipo de sueldo del IMSS.' )

PutHelp( "PRCP_TSIMSS", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_TSIMSS" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el periodo del movimiento.' )

PutHelp( "PRCP_PERMOV", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_PERMOV" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el nº de pago de la planilla de' )
aAdd( aHlpSpa, 'haberes en la fecha de movimiento' )

PutHelp( "PRCP_NPGMOV", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_NPGMOV" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la causa de la baja del IMSS' )

PutHelp( "PRCP_CBIMSS", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_CBIMSS" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la Fecha de envio al IMSS' )

PutHelp( "PRCP_DTIMSS", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_DTIMSS" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la hora de envio al IMSS' )

PutHelp( "PRCP_HRIMSS", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_HRIMSS" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del cargo que ocupaba el' )
aAdd( aHlpSpa, 'trabajador cuando ocurrio el movimiento' )

PutHelp( "PRCP_CARGO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_CARGO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del centro de costo donde estaba' )
aAdd( aHlpSpa, 'el trabajador cuando ocurrio el' )
aAdd( aHlpSpa, 'movimiento' )

PutHelp( "PRCP_CC    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_CC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la funcion que ocupaba el' )
aAdd( aHlpSpa, 'empleado cuando ocurrio el movimiento' )

PutHelp( "PRCP_CODFUN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_CODFUN" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del departamento en el que' )
aAdd( aHlpSpa, 'estabael trabajador cuando ocurrio el' )
aAdd( aHlpSpa, 'movimiento' )

PutHelp( "PRCP_DEPTO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_DEPTO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Tipo de Modificacion de' )
aAdd( aHlpSpa, 'Salario.' )

PutHelp( "PRCP_TIPALT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_TIPALT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Motivo de Baja segun la empresa.' )
aAdd( aHlpSpa, 'Consulte los codigos a traves de la' )
aAdd( aHlpSpa, 'tecla F3 posicionandose sobre el campo.' )

PutHelp( "PRCP_TIPFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RCP_TIPFIN" )

//
// Helps Tabela SRA
//
aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el codigo de la Sucursal' )

PutHelp( "PRA_FILIAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_FILIAL" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el codigo de identificacion del' )
aAdd( aHlpSpa, 'empleado, de formato numerico. Ejemplo:' )
aAdd( aHlpSpa, '000001, 000080.' )

PutHelp( "PRA_MAT    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_MAT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'El centro de costos determina el' )
aAdd( aHlpSpa, 'departamento donde sera destinado el' )
aAdd( aHlpSpa, 'empleado.' )

PutHelp( "PRA_CC     ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del centro de costo.' )

PutHelp( "PRA_DESCCC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DESCCC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Primer Nombre del Empleado.' )

PutHelp( "PRA_PRINOME", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PRINOME" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Segundo Nombre del Empleado.' )

PutHelp( "PRA_SECNOME", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_SECNOME" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe a que Codigo del Item Contable' )
aAdd( aHlpSpa, 'que el empleado esta asignado.' )

PutHelp( "PRA_ITEM   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ITEM" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la cedula de identidad.' )

PutHelp( "PRA_CIC    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CIC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el primer apellido del empleado' )

PutHelp( "PRA_PRISOBR", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PRISOBR" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe a que Codigo de Clase de Valor' )
aAdd( aHlpSpa, 'que el empleado esta asignado.' )

PutHelp( "PRA_CLVL   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CLVL" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Infome el numero de PIS del empleado.' )
aAdd( aHlpSpa, 'Esta informacion sera utilizada en la' )
aAdd( aHlpSpa, 'emision de informes y generacion de' )
aAdd( aHlpSpa, 'archivos magneticos de caracter legal.' )

PutHelp( "PRA_PIS    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PIS" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el segundo apellido del empleado' )

PutHelp( "PRA_SECSOBR", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_SECSOBR" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el  numero del DI - Documento' )
aAdd( aHlpSpa, 'deIdentidad del empleado.' )
aAdd( aHlpSpa, 'Esta informacion se utilizara en la' )
aAdd( aHlpSpa, 'emision de informes y generacion de' )
aAdd( aHlpSpa, 'archivos magneticos de carater legal.' )

PutHelp( "PRA_RG     ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_RG" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el nombre del empleado.' )

PutHelp( "PRA_NOME   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_NOME" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el numero del registro' )
aAdd( aHlpSpa, 'profesional del empleado.' )
aAdd( aHlpSpa, 'Esta informacion sera utilizada para' )
aAdd( aHlpSpa, 'emitir informes y archivos magneticos' )
aAdd( aHlpSpa, 'como RAIS, CAGED, FGTS, etc.' )

PutHelp( "PRA_NUMCP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_NUMCP" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la serie del Registro' )
aAdd( aHlpSpa, 'profesional del empleado.' )
aAdd( aHlpSpa, 'Esta funcion sera utilizada para emitir' )
aAdd( aHlpSpa, 'informes y archivos magneticos como' )
aAdd( aHlpSpa, 'RAIS, CAGEC, GPS, etc.' )

PutHelp( "PRA_SERCP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_SERCP" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione la Provincia de la Libreta' )
aAdd( aHlpSpa, 'deTrabajo del empleado, de acuerdo con' )
aAdd( aHlpSpa, 'la tabla 12. Esta informacion se' )
aAdd( aHlpSpa, 'utilizara para informes y archivos' )
aAdd( aHlpSpa, 'magneticos     como: RAIS, CAGED, GPS,' )
aAdd( aHlpSpa, 'etc.' )

PutHelp( "PRA_UFCP   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_UFCP" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'N§ de Licencia de Conducir del empleado' )

PutHelp( "PRA_HABILIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_HABILIT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Código de Liquidación Final del em-' )
aAdd( aHlpSpa, 'pleado para RAIS.' )

PutHelp( "PRA_RESERVI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_RESERVI" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'El número de la Credencial Cívica del' )
aAdd( aHlpSpa, 'empleado.' )

PutHelp( "PRA_TITULOE", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TITULOE" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe en este campo el nombre' )
aAdd( aHlpSpa, 'completodel empleado, cuando este tenga' )
aAdd( aHlpSpa, 'mas de  30 caracteres (maximo de 70' )
aAdd( aHlpSpa, 'caracteres).' )

PutHelp( "PRA_NOMECMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_NOMECMP" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'El número de la Zona / Sección de la' )
aAdd( aHlpSpa, 'Credencial Cívica del empleado.' )

PutHelp( "PRA_ZONASEC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ZONASEC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Dirección del Empleado.' )

PutHelp( "PRA_ENDEREC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ENDEREC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe sert tipeado:' )
aAdd( aHlpSpa, 'Complemento Dirección del empleado.' )

PutHelp( "PRA_COMPLEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_COMPLEM" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Código postal de la dirección del' )
aAdd( aHlpSpa, 'empleado.' )

PutHelp( "PRA_CEP    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CEP" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe informarse el' )
aAdd( aHlpSpa, 'Municipio del empleado.' )

PutHelp( "PRA_MUNICIP", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_MUNICIP" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Barrio en que vive el' )
aAdd( aHlpSpa, 'empleado.' )

PutHelp( "PRA_BAIRRO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_BAIRRO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione el Estado/Provincia/Region' )
aAdd( aHlpSpa, 'deorigen del empleado, de acuerdo con la' )
aAdd( aHlpSpa, 'tabla 12 del SX5.' )

PutHelp( "PRA_ESTADO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ESTADO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Teléfono del empleado.' )

PutHelp( "PRA_TELEFON", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TELEFON" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione la sigla de la provincia de' )
aAdd( aHlpSpa, 'nacimiento del empleado, de acuerdo con' )
aAdd( aHlpSpa, 'la tabla 12 del diccionario SX5.' )

PutHelp( "PRA_NATURAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_NATURAL" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Nombre del Padre del empleado.' )

PutHelp( "PRA_PAI    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PAI" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Nombre de la Madre del empleado.' )

PutHelp( "PRA_MAE    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_MAE" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione la nacionalidad del' )
aAdd( aHlpSpa, 'empleado,de acuerdo con la tabla 34 del' )
aAdd( aHlpSpa, 'diccionario SX5.' )

PutHelp( "PRA_NACIONA", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_NACIONA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo seleccione: El sexo del' )
aAdd( aHlpSpa, 'empleado.' )

PutHelp( "PRA_SEXO   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_SEXO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione el estado civil del' )
aAdd( aHlpSpa, 'empleado,de acuerdo con la tabla 33.' )

PutHelp( "PRA_ESTCIVI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ESTCIVI" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Año de Llegada de empleados extranje-' )
aAdd( aHlpSpa, 'ros.' )

PutHelp( "PRA_ANOCHEG", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ANOCHEG" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Número de dependientes para efecto de' )
aAdd( aHlpSpa, 'deducción en el Impuesto a las' )
aAdd( aHlpSpa, 'Gananciasretenido en la Fuente.' )

PutHelp( "PRA_DEPIR  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DEPIR" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Número de hijos menores que 14 años,' )
aAdd( aHlpSpa, 'con derecho a Asignación Familiar.' )

PutHelp( "PRA_DEPSF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DEPSF" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Fecha de Nacimiento del empleado.' )

PutHelp( "PRA_NASC   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_NASC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe "S" si hubo modificacion en la' )
aAdd( aHlpSpa, 'fecha de nacimiento del Empleado y "N"' )
aAdd( aHlpSpa, 'si no hubo modificacion. Se utiliza' )
aAdd( aHlpSpa, 'paraactualizar datos ante la Caixa' )
aAdd( aHlpSpa, 'EconomicaFederal.' )

PutHelp( "PRA_ALTNASC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ALTNASC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Fecha de Ingreso del empleado.' )

PutHelp( "PRA_ADMISSA", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ADMISSA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la fecha del ultimo reingreso' )
aAdd( aHlpSpa, 'del empleado.' )

PutHelp( "PRA_FECREI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_FECREI" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el codigo de localidad de pago.' )

PutHelp( "PRA_KEYLOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_KEYLOC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Fecha Opción FGTS del empleado.' )

PutHelp( "PRA_OPCAO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_OPCAO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Fecha de Despido del empleado.' )

PutHelp( "PRA_DEMISSA", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DEMISSA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Tipo de Rescision.' )

PutHelp( "PRA_TIPOFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TIPOFIN" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la fecha de vencimiento del' )
aAdd( aHlpSpa, 'primer periodo de experiencia del' )
aAdd( aHlpSpa, 'empleado. Se utiliza en el calculo de' )
aAdd( aHlpSpa, 'larescision de contrato y en el informe' )
aAdd( aHlpSpa, 'devencimiento de experiencia.' )

PutHelp( "PRA_VCTOEXP", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_VCTOEXP" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Infome la fecha de vencimiento del' )
aAdd( aHlpSpa, 'segundo periodo de experiencia del' )
aAdd( aHlpSpa, 'empleado.' )

PutHelp( "PRA_VCTEXP2", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_VCTEXP2" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'La fecha de vencimiento del examen' )
aAdd( aHlpSpa, 'médico del empleado.' )

PutHelp( "PRA_EXAMEDI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_EXAMEDI" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Código del banco y agencia en la cual' )
aAdd( aHlpSpa, 'será depositado el pago de sueldo del' )
aAdd( aHlpSpa, 'empleado.' )

PutHelp( "PRA_BCDEPSA", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_BCDEPSA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el número de la cuenta bancaria' )
aAdd( aHlpSpa, 'del empleado para que se deposite el' )
aAdd( aHlpSpa, 'sueldo.' )

PutHelp( "PRA_CTDEPSA", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CTDEPSA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe o Código do Banco e Agência na' )
aAdd( aHlpSpa, 'qual será depositada a Compensação por' )
aAdd( aHlpSpa, 'Tempo de Serviços (CTS) do funcionário.' )

PutHelp( "PRA_BCDPFGT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_BCDPFGT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe o número da Conta para depósito' )
aAdd( aHlpSpa, 'da Compensação por Tempo de Serviços' )
aAdd( aHlpSpa, '(CTS) do funcionário.' )

PutHelp( "PRA_CTDPFGT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CTDPFGT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione la situacion del empleado en' )
aAdd( aHlpSpa, 'la planilla, de acuerdo con la tabla 31.' )

PutHelp( "PRA_SITFOLH", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_SITFOLH" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Número de horas por contrato que el' )
aAdd( aHlpSpa, 'empleado trabaja por mes, para efecto' )
aAdd( aHlpSpa, 'de cálculo del Sueldo-hora.' )

PutHelp( "PRA_HRSMES ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_HRSMES" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Numero de horas de contrato' )
aAdd( aHlpSpa, 'que el empleado trabaja por semana.' )

PutHelp( "PRA_HRSEMAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_HRSEMAN" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Codigo de la Placa del' )
aAdd( aHlpSpa, 'empleado.' )

PutHelp( "PRA_CHAPA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CHAPA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Código del Turno de Trabajo al cual' )
aAdd( aHlpSpa, 'el empleado está asignado.' )

PutHelp( "PRA_TNOTRAB", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TNOTRAB" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Código de la función del empleado, de' )
aAdd( aHlpSpa, 'acuerdo con tabla definida en el' )
aAdd( aHlpSpa, 'Archivode Funciones.' )

PutHelp( "PRA_CODFUNC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CODFUNC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Codigo de Ocupaciones.' )

PutHelp( "PRA_CODCBO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CODCBO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la Descripción de la Función.' )

PutHelp( "PRA_DESCFUN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DESCFUN" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Código correspondiente a la categoría' )
aAdd( aHlpSpa, 'ocupacional del empleado en el estable-' )
aAdd( aHlpSpa, 'cimiento, según estructura agregada a' )
aAdd( aHlpSpa, 'laClasificación Brasilera de' )
aAdd( aHlpSpa, 'Ocupaciones.' )

PutHelp( "PRA_CBO    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CBO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione el codigo correspondiente al' )
aAdd( aHlpSpa, 'tipo de pago del Impuesto Sindical,' )
aAdd( aHlpSpa, 'descontado del empleado, de acuerdo con' )
aAdd( aHlpSpa, 'la tabla 29.' )

PutHelp( "PRA_PGCTSIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PGCTSIN" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe "S" si hubo modificacion del' )
aAdd( aHlpSpa, 'CBOdel Empleado, y "N" si no hubo' )
aAdd( aHlpSpa, 'modificacion del CBO del empleado.' )
aAdd( aHlpSpa, 'Se utiliza para actualizar dados ante' )
aAdd( aHlpSpa, 'laCaja Economica Federal.' )

PutHelp( "PRA_ALTCBO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ALTCBO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Código del Sindicato al cual el' )
aAdd( aHlpSpa, 'empleadopertenece.' )

PutHelp( "PRA_SINDICA", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_SINDICA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Identifica el tipo de pago por contrato.' )

PutHelp( "PRA_PROCES ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PROCES" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la Descripción del Sindicato.' )

PutHelp( "PRA_DESCSIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DESCSIN" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el periodo en que el empleado' )
aAdd( aHlpSpa, 'ingreso.' )

PutHelp( "PRA_PERADM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PERADM" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el numero de pago del periodo' )
aAdd( aHlpSpa, 'deingreso del empleado.' )

PutHelp( "PRA_PAGADM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PAGADM" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Codigo de Asistencia Medica' )
aAdd( aHlpSpa, 'escogido  por el empleado.' )

PutHelp( "PRA_ASMEDIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ASMEDIC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Número de dependientes que participan' )
aAdd( aHlpSpa, 'del plan de asistencia médica del em-' )
aAdd( aHlpSpa, 'pleado.' )

PutHelp( "PRA_DPASSME", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DPASSME" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Obra social del empleado' )

PutHelp( "PRA_OBRASOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_OBRASOC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo se debe elegir el tipo de' )
aAdd( aHlpSpa, 'aumento por Tiempo de servicio que el' )
aAdd( aHlpSpa, 'empleado recibira.' )

PutHelp( "PRA_ADTPOSE", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ADTPOSE" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, '"S" para empleados que tienen derecho' )
aAdd( aHlpSpa, 'acesta básica y "N" para los que no' )
aAdd( aHlpSpa, 'tienen derecho.' )

PutHelp( "PRA_CESTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CESTAB" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Código del Vale Alimentación usado' )
aAdd( aHlpSpa, 'por el empleado para efecto de descuen-' )
aAdd( aHlpSpa, 'to.' )

PutHelp( "PRA_VALEREF", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_VALEREF" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe informarse: El' )
aAdd( aHlpSpa, 'porcentaje de pensión alimenticia que' )
aAdd( aHlpSpa, 'sedescontara, se calculara basado en el' )
aAdd( aHlpSpa, 'concepto con incidencia para pension.' )

PutHelp( "PRA_PENSALI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PENSALI" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Porcentaje a ser usado para cálculo' )
aAdd( aHlpSpa, 'del anticipo de Sueldo del empleado.' )

PutHelp( "PRA_PERCADT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PERCADT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione la categoria funcional en la' )
aAdd( aHlpSpa, 'cual se encuadra el empleado, de' )
aAdd( aHlpSpa, 'acuerdocon la tabla 28.' )

PutHelp( "PRA_CATFUNC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CATFUNC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la periodicidad en que se' )
aAdd( aHlpSpa, 'realizan los pagos, de acuerdo con la' )
aAdd( aHlpSpa, 'tabla 40.' )

PutHelp( "PRA_TIPOPGT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TIPOPGT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Sueldo del empleado en el Contrato.' )

PutHelp( "PRA_SALARIO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_SALARIO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Este campo indica el sueldo anterior' )
aAdd( aHlpSpa, 'delempleado.' )

PutHelp( "PRA_ANTEAUM", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ANTEAUM" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debera informarse: Si' )
aAdd( aHlpSpa, 'hubiera otro empleo con descuento de' )
aAdd( aHlpSpa, 'INSS, informar la base de calculo' )
aAdd( aHlpSpa, 'utilizada.' )

PutHelp( "PRA_BASEINS", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_BASEINS" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe informarse: El valor' )
aAdd( aHlpSpa, 'pagado a la seguridad en otro empleo' )
aAdd( aHlpSpa, 'quese deducira del valor por pagar en el' )
aAdd( aHlpSpa, 'mes.' )

PutHelp( "PRA_INSSOUT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_INSSOUT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Número de horas que serán' )
aAdd( aHlpSpa, 'consideradaspara cálculo de' )
aAdd( aHlpSpa, 'peligrosidad.' )

PutHelp( "PRA_PERICUL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PERICUL" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el tipo de Rescision.' )

PutHelp( "PRA_TIPOAFA", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TIPOAFA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Número de horas que serán' )
aAdd( aHlpSpa, 'consideradaspara cálculo de' )
aAdd( aHlpSpa, 'insalubridadmínima.' )

PutHelp( "PRA_INSMIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_INSMIN" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Número de horas que serán' )
aAdd( aHlpSpa, 'consideradaspara cálculo de' )
aAdd( aHlpSpa, 'insalubridadpromedio.' )

PutHelp( "PRA_INSMED ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_INSMED" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Número de horas que serán' )
aAdd( aHlpSpa, 'consideradaspara cálculo de' )
aAdd( aHlpSpa, 'insalubridadmáxima.' )

PutHelp( "PRA_INSMAX ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_INSMAX" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el periodo de pago en el cual' )
aAdd( aHlpSpa, 'elempleado obtuvo el ultimo aumento de' )
aAdd( aHlpSpa, 'sueldo.' )

PutHelp( "PRA_PERAUM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PERAUM" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el numero de pago del periodo' )
aAdd( aHlpSpa, 'enel cual el empleado obtuvo el ultimo' )
aAdd( aHlpSpa, 'aumento de sueldo.' )

PutHelp( "PRA_PAGAUM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PAGAUM" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Tipo de Ingreso, que puede' )
aAdd( aHlpSpa, 'ser "Normal" (todo el dia, todos los' )
aAdd( aHlpSpa, 'dias de la semana); "Ocasional"; "Por' )
aAdd( aHlpSpa, 'hora o tiempo parcial"; si ingreso o' )
aAdd( aHlpSpa, 'tuvo ausencias en el mes, se' )
aAdd( aHlpSpa, 'considerara"No trabajo el mes completo".' )

PutHelp( "PRA_TIPOADM", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TIPOADM" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione el codigo de licencia para' )
aAdd( aHlpSpa, 'calculo de FGTS del empleadoo, de' )
aAdd( aHlpSpa, 'acuerdo con la tabla 30.' )

PutHelp( "PRA_AFASFGT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_AFASFGT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el tipo de sueldo, de acuerdo' )
aAdd( aHlpSpa, 'con las opciones:' )
aAdd( aHlpSpa, '0= Fijo.' )
aAdd( aHlpSpa, '1= Variable.' )
aAdd( aHlpSpa, '2= No variable.' )

PutHelp( "PRA_TIPOSAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TIPOSAL" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione el codigo de vinculo laboral' )
aAdd( aHlpSpa, 'del empleado, con relacion a la RAIS,' )
aAdd( aHlpSpa, 'deacuerdo con la tabla 25.' )

PutHelp( "PRA_VIEMRAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_VIEMRAI" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione el codigo del grado de' )
aAdd( aHlpSpa, 'instruccion del empleado, de acuerdo' )
aAdd( aHlpSpa, 'conla RAIS y segund la tabla 26.' )

PutHelp( "PRA_GRINRAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_GRINRAI" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione el codigo de rescision del' )
aAdd( aHlpSpa, 'empleado, utilizado en la RAIS, de' )
aAdd( aHlpSpa, 'acuerdo con la tabla 27.' )

PutHelp( "PRA_RESCRAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_RESCRAI" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Números de meses trabajados anterior-' )
aAdd( aHlpSpa, 'mente en la empresa.' )

PutHelp( "PRA_MESTRAB", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_MESTRAB" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la cantidad de meses trabajados' )
aAdd( aHlpSpa, 'en otras empresas con vinculo laboral' )
aAdd( aHlpSpa, 'enlos ultimos 36 meses. Este dato se' )
aAdd( aHlpSpa, 'utiliza en el calculo del Acuerdo' )
aAdd( aHlpSpa, 'colectivo laboral y en el seguro de' )
aAdd( aHlpSpa, 'desempleo.' )

PutHelp( "PRA_MESESAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_MESESAN" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe "S" si hubo modificacion de la' )
aAdd( aHlpSpa, 'Direccion del Empleado, y "N" si no' )
aAdd( aHlpSpa, 'hubomodificacion.' )
aAdd( aHlpSpa, 'Se utiliza para actualizar datos ante' )
aAdd( aHlpSpa, 'laCaixa Economica Federal.' )

PutHelp( "PRA_ALTEND ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ALTEND" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Digite: "S" - Modificado' )
aAdd( aHlpSpa, '"N" - No Modificado' )

PutHelp( "SRA_ALTEND ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado a solução do campo " + "RA_ALTEND" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe "S" si hubo modificacion del Nº' )
aAdd( aHlpSpa, 'del Registro Profesional del empleado,' )
aAdd( aHlpSpa, 'y"N" si no hubo. Se utilizara para' )
aAdd( aHlpSpa, 'actualizacion de datos ante la Caja' )
aAdd( aHlpSpa, 'Economica Federal.' )

PutHelp( "PRA_ALTCP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ALTCP" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Digite: "S" - Modificado' )
aAdd( aHlpSpa, '"N" - No Modificado' )

PutHelp( "SRA_ALTCP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado a solução do campo " + "RA_ALTCP" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe "S" si hubo modificacion del Nº' )
aAdd( aHlpSpa, 'del PIS del empleado y "N" si no hubo' )
aAdd( aHlpSpa, 'modificacion.' )
aAdd( aHlpSpa, 'Se utiliza para actualizar datos ante' )
aAdd( aHlpSpa, 'laCaja Economica Federal.' )

PutHelp( "PRA_ALTPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ALTPIS" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Digite: "S" - Modificado' )
aAdd( aHlpSpa, '"N" - No Modificado' )

PutHelp( "SRA_ALTPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado a solução do campo " + "RA_ALTPIS" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe:' )
aAdd( aHlpSpa, 'S - Si hubiera modificaciones en la' )
aAdd( aHlpSpa, 'fecha de admision' )
aAdd( aHlpSpa, 'N - Si no hay modificaciones. Se' )
aAdd( aHlpSpa, 'utilizara en la actualizacion de datos' )
aAdd( aHlpSpa, 'ante la Caixa Econômica Federal.' )

PutHelp( "PRA_ALTADM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ALTADM" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'digite:' )
aAdd( aHlpSpa, 'S= Modificado' )
aAdd( aHlpSpa, 'N= No' )

PutHelp( "SRA_ALTADM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado a solução do campo " + "RA_ALTADM" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe "S" si hay modificaciones en la' )
aAdd( aHlpSpa, 'opcion del FGTS (Fondo de garantia del' )
aAdd( aHlpSpa, 'trabajador) y "N" si no hubo' )
aAdd( aHlpSpa, 'modificacion. Se utiliza para' )
aAdd( aHlpSpa, 'actualizardatos ante la Caja Economica' )
aAdd( aHlpSpa, 'Federal.' )

PutHelp( "PRA_ALTOPC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ALTOPC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Digitar "S"= Modificado' )
aAdd( aHlpSpa, '"N"= NO.' )

PutHelp( "SRA_ALTOPC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado a solução do campo " + "RA_ALTOPC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe:' )
aAdd( aHlpSpa, 'S - Si hay modificaciones del nombre' )
aAdd( aHlpSpa, 'delempleado' )
aAdd( aHlpSpa, 'N - si no hay modificaciones.' )

PutHelp( "PRA_ALTNOME", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ALTNOME" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione el codigo de retencion de I.' )
aAdd( aHlpSpa, 'R. si el codigo es diferente del codigo' )
aAdd( aHlpSpa, '0561, de acuerdo con la tabla 37.' )

PutHelp( "PRA_CODRET ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CODRET" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo de retención deseado.' )

PutHelp( "SRA_CODRET ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado a solução do campo " + "RA_CODRET" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser informado el nú-' )
aAdd( aHlpSpa, 'mero de la credencial del empleado.' )

PutHelp( "PRA_CRACHA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CRACHA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser informado el có-' )
aAdd( aHlpSpa, 'digo de la regla de anotación pertene-' )
aAdd( aHlpSpa, 'ciente al empleado.' )

PutHelp( "PRA_REGRA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_REGRA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la fecha de aumento del sueldo.' )

PutHelp( "PRA_FECAUM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_FECAUM" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la Fecha de modificacion de' )
aAdd( aHlpSpa, 'sueldo para la Ficha de registro,' )
aAdd( aHlpSpa, 'Historico salarial (SR3/SR7) y para los' )
aAdd( aHlpSpa, 'campos que se generan en la tabla' )
aAdd( aHlpSpa, 'Historial del empleado (SR9): RA_CC,' )
aAdd( aHlpSpa, 'RA_CIC, RA_PIS, RA_RG, RA_NOME,' )
aAdd( aHlpSpa, 'RA_NUMCP, RA_SERCP, RA_UFCP,' )
aAdd( aHlpSpa, 'RA_ENDEREC,RA_COMPLEM, RA_CEP,' )
aAdd( aHlpSpa, 'RA_MUNICIP,         RA_TELEFON, RA_PAI,' )
aAdd( aHlpSpa, 'RA_MAE, RA_ESTCIVI, RA_NASC, RA_ADMISSA,' )
aAdd( aHlpSpa, 'RA_OPCAO,          RA_KEYLOC,' )
aAdd( aHlpSpa, 'RA_TNOTRAB, RA_CBO,          RA_SINDICA.' )

PutHelp( "PRA_DATAALT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DATAALT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe uma data válida.' )

PutHelp( "SRA_DATAALT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado a solução do campo " + "RA_DATAALT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione el tipo de modificacion' )
aAdd( aHlpSpa, 'salarial efectuada para un empleado, de' )
aAdd( aHlpSpa, 'acuerdo con la tabla 41.' )

PutHelp( "PRA_TIPOALT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TIPOALT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Para consulta de la tabla Pulse [F3].' )

PutHelp( "SRA_TIPOALT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado a solução do campo " + "RA_TIPOALT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado el' )
aAdd( aHlpSpa, 'nombredel  archivo  que  tenga la  foto' )
aAdd( aHlpSpa, 'del  empleado en el formato de Bitmap.' )

PutHelp( "PRA_BITMAP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_BITMAP" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Digite aqui la Clave de acceso del' )
aAdd( aHlpSpa, 'empleado al Terminal de Consulta.' )

PutHelp( "PRA_SENHA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_SENHA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Categoria del empleado utilizada en la' )
aAdd( aHlpSpa, 'generacion del SEFIP.' )
aAdd( aHlpSpa, 'Informe el codigo de la categoria del' )
aAdd( aHlpSpa, 'trabajador de acuerdo con la tabla de' )
aAdd( aHlpSpa, 'categorias del SEFIP.' )

PutHelp( "PRA_CATEG  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CATEG" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la categoria conforme manual' )
aAdd( aHlpSpa, 'delSEFIP.' )

PutHelp( "SRA_CATEG  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado a solução do campo " + "RA_CATEG" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser tipeado:' )
aAdd( aHlpSpa, 'Número de la Ficha de Registro.' )

PutHelp( "PRA_FICHA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_FICHA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser informada la' )
aAdd( aHlpSpa, 'Secuencia de Turno del empleado, usada' )
aAdd( aHlpSpa, 'en el Módulo del Reloj Fichador Elec-' )
aAdd( aHlpSpa, 'trónico.' )

PutHelp( "PRA_SEQTURN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_SEQTURN" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la Secuencia de Turno que el' )
aAdd( aHlpSpa, 'empleado está comenzando en el período' )
aAdd( aHlpSpa, 'de cómputo del reloj.' )

PutHelp( "SRA_SEQTURN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado a solução do campo " + "RA_SEQTURN" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Nivell del empleado.' )
aAdd( aHlpSpa, 'Este campo es usado para comprobar' )
aAdd( aHlpSpa, 'si el empleado puede o no realizar' )
aAdd( aHlpSpa, 'un ensayo.' )

PutHelp( "PRA_NIVEL  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_NIVEL" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre por el cual el empleado es más' )
aAdd( aHlpSpa, 'conocido dentro de la empresa.' )

PutHelp( "PRA_APELIDO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_APELIDO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Usado por el sistema para' )
aAdd( aHlpSpa, 'identificacióndel empleado en locales' )
aAdd( aHlpSpa, 'donde el Nombre completo o la Matrícula' )
aAdd( aHlpSpa, 'no son conve-   nientes.' )

PutHelp( "SRA_APELIDO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado a solução do campo " + "RA_APELIDO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Numero de Registro del' )
aAdd( aHlpSpa, 'Empleado.' )

PutHelp( "PRA_REGISTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_REGISTR" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'De acuerdo con el tipo de contrato de' )
aAdd( aHlpSpa, 'trabajo, informe:' )
aAdd( aHlpSpa, '1 - Plazo Indeterminado;' )
aAdd( aHlpSpa, '2 - Plazo Determinado.' )

PutHelp( "PRA_TPCONTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TPCONTR" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Indique el medio de recepcion de copias' )
aAdd( aHlpSpa, 'del empleado.' )
aAdd( aHlpSpa, '1 - Copias electronicas' )
aAdd( aHlpSpa, '2 - Copias en papel' )
aAdd( aHlpSpa, '3 - Ambos' )
aAdd( aHlpSpa, '4 - No recibe copias.' )

PutHelp( "PRA_TPRCBT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TPRCBT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Digite aqui el Mensaje al empleado.' )

PutHelp( "PRA_TCFMSG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TCFMSG" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el codigo de la exposicion a' )
aAdd( aHlpSpa, 'substancias nocivas, de acuerdo con la' )
aAdd( aHlpSpa, 'tabla SEFIP, si la empresa expone sus' )
aAdd( aHlpSpa, 'empleados a substancias nocivas.' )

PutHelp( "PRA_OCORREN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_OCORREN" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Para empleados con categoria Pro-labore' )
aAdd( aHlpSpa, 'o autonomo, informe:' )
aAdd( aHlpSpa, 'S - si debe descontarse el INSS sobre' )
aAdd( aHlpSpa, 'elsalario de contribucion.' )
aAdd( aHlpSpa, 'N - no debe ser descontado.' )

PutHelp( "PRA_INSSSC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_INSSSC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Para los empleados cuya categoria es' )
aAdd( aHlpSpa, 'Pro-labore o autonomo, informe la clase' )
aAdd( aHlpSpa, 'de salario de contribucion del 0 al 9.' )

PutHelp( "PRA_CLASSEC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CLASSEC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Porcentaje de accidente de' )
aAdd( aHlpSpa, 'trabajo decurrente de los riesgos' )
aAdd( aHlpSpa, 'conforme el grado: bajo, mediano o' )
aAdd( aHlpSpa, 'alto.Este campo sólo se deberá informar' )
aAdd( aHlpSpa, 'si esdiferente del porcentaje del centro' )
aAdd( aHlpSpa, 'de  costo y diferente del porcentaje del' )
aAdd( aHlpSpa, 'parámetro Cargas de la Empresa, pues' )
aAdd( aHlpSpa, 'no se considerarán estos campos, siendo' )
aAdd( aHlpSpa, 'necesario informar el porcentaje total' )
aAdd( aHlpSpa, 'del empleado más la parte de la' )
aAdd( aHlpSpa, 'empresa.' )

PutHelp( "PRA_PERCSAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PERCSAT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Digite aqui es o no Distribuidor de' )
aAdd( aHlpSpa, 'Documentos (S/N).' )

PutHelp( "PRA_DISTSN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DISTSN" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione el Organismo Emisor del' )
aAdd( aHlpSpa, 'Documento Nacional de Identidad (DNI),' )
aAdd( aHlpSpa, 'de acuerdo con la tabla 64.' )

PutHelp( "PRA_RGORG  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_RGORG" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe:' )
aAdd( aHlpSpa, '1 - si el empleado es Deficiente' )
aAdd( aHlpSpa, 'fisico.2 - si no es deficiente.' )

PutHelp( "PRA_DEFIFIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DEFIFIS" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Presione "S" para que las informaciones' )
aAdd( aHlpSpa, 'del Banco de Horas computadas para este' )
aAdd( aHlpSpa, 'empleado sean enviadas para la Liquida-' )
aAdd( aHlpSpa, 'cion.' )

PutHelp( "PRA_BHFOL  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_BHFOL" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si el funcionario es' )
aAdd( aHlpSpa, 'Beneficiario Rehabilitado,' )
aAdd( aHlpSpa, 'DiscapacitadoHabilitado o si no se' )
aAdd( aHlpSpa, 'aplica. Campo     utilizado para' )
aAdd( aHlpSpa, 'generacion del Perfil    Profesiográfico' )
aAdd( aHlpSpa, 'de la Seguridad Social.' )

PutHelp( "PRA_BRPDH  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_BRPDH" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Presione "S" para que las horas del' )
aAdd( aHlpSpa, 'empleado sean consideradas para el' )
aAdd( aHlpSpa, 'Bancode Horas.' )

PutHelp( "PRA_ACUMBH ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ACUMBH" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser digitado:' )
aAdd( aHlpSpa, 'La Raza/Color de Empleado.' )

PutHelp( "PRA_RACACOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_RACACOR" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Digite aqui el codigo de la Tabla' )
aAdd( aHlpSpa, 'Salarial a la que el empleado per-' )
aAdd( aHlpSpa, 'tenece.' )

PutHelp( "PRA_TABELA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TABELA" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Digite aqui el Nivel da la Tabla' )
aAdd( aHlpSpa, 'Salarial a la que el empleado' )
aAdd( aHlpSpa, 'pertenece.' )

PutHelp( "PRA_TABNIVE", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TABNIVE" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Digite aqui el Intervalo de la Tabla' )
aAdd( aHlpSpa, 'Salarial a la que el empleado pertenece.' )

PutHelp( "PRA_TABFAIX", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TABFAIX" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, "Informe 'S' si el empleado recibe" )
aAdd( aHlpSpa, "e-maily 'N' si el empleado no recibe" )
aAdd( aHlpSpa, 'e-mail.  Si está con S, el empleado' )
aAdd( aHlpSpa, 'puede recibirel estado de cuenta del' )
aAdd( aHlpSpa, 'pago por email.' )

PutHelp( "PRA_RECMAIL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_RECMAIL" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo debe ser digitado:' )
aAdd( aHlpSpa, 'S-Si o N-No. Para recibir o no recibir' )
aAdd( aHlpSpa, 'las Fichas de No Conformidades.' )

PutHelp( "PRA_RECPFNC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_RECPFNC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Dirección de Correo Electrónico del' )
aAdd( aHlpSpa, 'empleado (e-mail).' )

PutHelp( "PRA_EMAIL  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_EMAIL" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Usado para envío de alertas de existen-' )
aAdd( aHlpSpa, 'cia de pendencias en el Control de Do-' )
aAdd( aHlpSpa, 'cumentos.' )

PutHelp( "SRA_EMAIL  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado a solução do campo " + "RA_EMAIL" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de seguros que el empleado paga' )
aAdd( aHlpSpa, 'que es deducible del impuesto a las' )
aAdd( aHlpSpa, 'ganacias.' )

PutHelp( "PRA_PRIMSEG", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PRIMSEG" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Porcentaje de FGTS para cal-' )
aAdd( aHlpSpa, 'culo del deposito mensual. Debe ser' )
aAdd( aHlpSpa, 'informado solo para empleados con por-' )
aAdd( aHlpSpa, 'centaje diferenciado o en caso de Pro-' )
aAdd( aHlpSpa, 'Labore.' )

PutHelp( "PRA_PERFGTS", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PERFGTS" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la fecha de vencimiento del' )
aAdd( aHlpSpa, 'periodo de estabilidad del empleado,' )
aAdd( aHlpSpa, 'cuando exista. Esta fecha servira de' )
aAdd( aHlpSpa, 'alerta en el calculo de una liquidacion' )
aAdd( aHlpSpa, 'final de un empleado con estabilidad.' )

PutHelp( "PRA_DTVTEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DTVTEST" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Digite el codigo profesional del' )
aAdd( aHlpSpa, 'empleado.' )

PutHelp( "PRA_CODIGO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CODIGO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Mensaje del empleado.' )

PutHelp( "PRA_MEMOTCF", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_MEMOTCF" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe:' )
aAdd( aHlpSpa, '1 - si el tipo de recepcion de email es' )
aAdd( aHlpSpa, 'en HTML.' )
aAdd( aHlpSpa, '2 - si el tipo de recepcion de email es' )
aAdd( aHlpSpa, 'solamente texto.' )

PutHelp( "PRA_TPMAIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TPMAIL" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Código del Cargo del' )
aAdd( aHlpSpa, 'empleadosegun la tabla definida en el' )
aAdd( aHlpSpa, 'Archivo deCargos. El Codigo del Cargo' )
aAdd( aHlpSpa, 'debera      respetar el Centro de costo' )
aAdd( aHlpSpa, 'del         empleado. Cuando se trate de' )
aAdd( aHlpSpa, 'informe, sino se informa este campo, se' )
aAdd( aHlpSpa, 'considerarael Cargo asociado a la' )
aAdd( aHlpSpa, 'Funcion del      Empleado.' )

PutHelp( "PRA_CARGO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CARGO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del Cargo.' )

PutHelp( "PRA_DCARGO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DCARGO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Habilitacion del Registro' )

PutHelp( "PRA_MSBLQL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_MSBLQL" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la forma de cobranza del pago.' )

PutHelp( "PRA_RECPAGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_RECPAGO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de titulacion del profesor.' )

PutHelp( "PRA_CODTIT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CODTIT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Si la empresa fuera usuaria del portal' )
aAdd( aHlpSpa, 'Conectividade Social da CAIXA, digite' )
aAdd( aHlpSpa, 'laClave de Identificacion del empleado,' )
aAdd( aHlpSpa, 'generada por el portal cuando se' )
aAdd( aHlpSpa, 'informela homologacion rescisoria,  para' )
aAdd( aHlpSpa, 'que seimprima en el Acta de Rescision' )
aAdd( aHlpSpa, 'Contractual.' )

PutHelp( "PRA_CHIDENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CHIDENT" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Codigo del Puesto del' )
aAdd( aHlpSpa, 'Empleado' )

PutHelp( "PRA_POSTO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_POSTO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Órgano Emisor del DNI para' )
aAdd( aHlpSpa, 'emitir la CAT.' )

PutHelp( "PRA_RGEXP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_RGEXP" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccione el estado del RG del' )
aAdd( aHlpSpa, 'empleado, de acuerdo con la tabla 12.' )

PutHelp( "PRA_RGUF   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_RGUF" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Debe informarse el tipo de documento de' )
aAdd( aHlpSpa, 'la Cedula de Identidad.' )

PutHelp( "PRA_TIPODOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TIPODOC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Describa el servicio prestado por el' )
aAdd( aHlpSpa, 'funcionario autonomo a la empresa.' )

PutHelp( "PRA_SERVICO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_SERVICO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Organo emisor del documento' )
aAdd( aHlpSpa, 'de Identidad.' )

PutHelp( "PRA_ORGEMRG", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ORGEMRG" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el tipo de deficiencia fisica' )
aAdd( aHlpSpa, 'del Empleado.' )

PutHelp( "PRA_TPDEFFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_TPDEFFI" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el numero de inscripcion del' )
aAdd( aHlpSpa, 'Autonomo' )

PutHelp( "PRA_NUMINSC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_NUMINSC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del departamento del empleado,' )
aAdd( aHlpSpa, 'deacuerdo con tabla definida en Registro' )
aAdd( aHlpSpa, 'de Departamentos.' )

PutHelp( "PRA_DEPTO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DEPTO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del Departamento' )

PutHelp( "PRA_DDEPTO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_DDEPTO" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Código Único.' )

PutHelp( "PRA_CODUNIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_CODUNIC" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Los movimientos deben efectuarse por la' )
aAdd( aHlpSpa, 'rutina Movimientos entre Sucursales.' )

PutHelp( "PRA_PRCFCH ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PRCFCH" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el ultimo periodo finalizado.' )

PutHelp( "PRA_PERFCH ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PERFCH" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el ultimo numero de pago' )
aAdd( aHlpSpa, 'realizado.' )

PutHelp( "PRA_NUPFCH ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_NUPFCH" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Para los trabajadores que tengan' )
aAdd( aHlpSpa, 'contratos en moneda extranjera, en este' )
aAdd( aHlpSpa, 'campo deberá informar el tipo de moneda' )
aAdd( aHlpSpa, 'para conversión en las tasas en el' )
aAdd( aHlpSpa, 'cálculo.' )

PutHelp( "PRA_MOEDAPG", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_MOEDAPG" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Digite  Regimen utilizado.' )

PutHelp( "PRA_REGIME ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_REGIME" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el IDM.' )

PutHelp( "PRA_FWIDM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_FWIDM" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el ultimo procedimiento' )
aAdd( aHlpSpa, 'finalizado.' )

PutHelp( "PRA_ROTFCH ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_ROTFCH" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo se almacena la fecha de' )
aAdd( aHlpSpa, 'laexportacion para la aplicacion Totvs' )
aAdd( aHlpSpa, 'Control de acceso.' )

PutHelp( "PRA_RHEXP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_RHEXP" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la fecha de licencia por' )
aAdd( aHlpSpa, 'molestia grave.' )

PutHelp( "PRA_MOLEST ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_MOLEST" )

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el Numero de Pasaporte' )

PutHelp( "PRA_PASSPOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "RA_PASSPOR" )

AutoGrLog( CRLF + "Final da Atualização" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF )

Return {}
