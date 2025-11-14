#Include "updfin012.CH"  
#include "tbiconn.ch" 
#Include "Protheus.ch"
#Include "FILEIO.ch"

#DEFINE TABLE 		1
#DEFINE TRIGGER	2
#DEFINE PROC	 	3
#DEFINE FUN 		4
#DEFINE SEQ 		5
#DEFINE DROP 		6
#DEFINE IDX 		7
#DEFINE UPDTABLE 	8
#DEFINE ALTTABLE 	9
#DEFINE INSTABLE 	10


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCTrSQL
Criacao de Triggers do tipo "exclusiva" (para cada empresa) para SGDB tipo MS-SQL SERVER
Estas triggers existem para tabelas do tipo XXX010, XXX020, XXX030. 

@author  Denis D. Almeida / Cesar Bianchi / Alberto Deviciente
@version P10
@since 	 05/05/08
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCTrSQL(cEmpresa1, cFilial1)  
Local cSQL 		:= ""
Local aRet 		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a criação da Trigger TR_SX5XX0                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " If Object_id ('TR_SX5"+alltrim(cEmpresa1)+"0','TR') Is Not Null "
cSQL += Chr(10) + "    Drop Trigger dbo.TR_SX5"+alltrim(cEmpresa1)+"0"
ClsSqlApply("TR_SX5"+alltrim(cEmpresa1),cSQL,DROP)

cSQL := "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 06/05/2008"
cSQL += Chr(10) + "-- Description:	Trigger - É disparada na inclusao, alteracao e exclusao "
cSQL += Chr(10) + "--              de registros na tabela SX5. (05=Tipos de Documentos; FF=Titulacao do Professor)"
cSQL += Chr(10) + "--              "
cSQL += Chr(10) + "--              Chama a procedure para replicar a manutencao nas tabelas do CLASSIS.NET (RM)"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "create trigger dbo.TR_SX5"+alltrim(cEmpresa1)+"0 "
cSQL += Chr(10) + "   on dbo.SX5"+alltrim(cEmpresa1)+"0 "
//Criptografa a trigger
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
Endif
cSQL += Chr(10) + "	after insert, delete, update "
cSQL += Chr(10) + "as "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	--Declaracao de Variaveis"
cSQL += Chr(10) + "	declare @cEmpresa	 varchar(2)"
cSQL += Chr(10) + "	declare @cFilial	 varchar(2)"
cSQL += Chr(10) + "	declare @cTabelaOld	 varchar(2)"
cSQL += Chr(10) + "	declare @cTabelaNew	 varchar(2)"
cSQL += Chr(10) + "	declare @cChaveOld	 varchar(6)"
cSQL += Chr(10) + "	declare @cChaveNew	 varchar(6)"
cSQL += Chr(10) + "	declare @cDescriOld	 varchar(55)"
cSQL += Chr(10) + "	declare @cDescriNew	 varchar(55)"
cSQL += Chr(10) + "	declare @cDeletNew	 varchar(1)"
cSQL += Chr(10) + "	declare @cOperacao	 varchar(1)"
cSQL += Chr(10) + "	declare @cX5Chave     varchar(6)"
cSQL += Chr(10) + "	declare @nPAGREC     int"
cSQL += Chr(10) + "	declare @nEDEVOLUCAO int"
cSQL += Chr(10) + "	declare @cTabSX5     varchar(2)"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	--Inicializacao de variavel"
cSQL += Chr(10) + "	set @cEmpresa	= '"+alltrim(cEmpresa1)+"' --Codigo da empresa em questao"
cSQL += Chr(10) + "	set @cTabSX5 = '  '"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	Select "
cSQL += Chr(10) + "		@cTabelaOld = X5_TABELA,"
cSQL += Chr(10) + "		@cChaveOld  = X5_CHAVE, "
cSQL += Chr(10) + "		@cDescriOld = X5_DESCRI"
cSQL += Chr(10) + "		From Deleted"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	Select "
cSQL += Chr(10) + "		@cFilial    = X5_FILIAL,"
cSQL += Chr(10) + "		@cTabelaNew = X5_TABELA,"
cSQL += Chr(10) + "		@cChaveNew  = X5_CHAVE, "
cSQL += Chr(10) + "		@cDescriNew = X5_DESCRI, "
cSQL += Chr(10) + "		@cDeletNew  = D_E_L_E_T_"
cSQL += Chr(10) + "		From Inserted"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	if @cTabelaOld = '05' or @cTabelaNew = '05' --Verifica se a manutenção foi feita na tabela de (Tipos de Documentos)"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			set @cTabSX5	 = '05'"
cSQL += Chr(10) + "			set @nPAGREC	 = 1"
cSQL += Chr(10) + "			set @nEDEVOLUCAO = 0"
cSQL += Chr(10) + "			set @cX5Chave	 = @cChaveNew"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "	else if @cTabelaOld = 'FF' or @cTabelaNew = 'FF' --Verifica se a manutenção foi feita na tabela de (Titulacao do Professor)"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			set @cTabSX5	 = 'FF'"
cSQL += Chr(10) + "			set @cX5Chave	 = @cChaveNew"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	if @cTabSX5 in ('05', 'FF') --05=Tipos de Documentos; FF=Titulacao do Professor"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			/* Verifica o tipo de operacao que foi efetuado (Insercao, atualizacao, delecao) */"
cSQL += Chr(10) + "			if (@cDeletNew = '*') or (@cTabelaOld = @cTabSX5 and @cTabelaNew != @cTabSX5)"
cSQL += Chr(10) + "				begin				"
cSQL += Chr(10) + "					set @cOperacao = 'D' --Exclusao"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			else if (@cChaveOld != @cChaveNew) or (@cDescriOld != @cDescriNew)"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					set @cOperacao = 'U' --Atualizacao"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			else"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					set @cOperacao = 'I' --Inclusao"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "			--Verifica qual Procedure sera executada"
cSQL += Chr(10) + "			if @cTabSX5 = '05' --05=Tipos de Documentos"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					/* Executa a Procedure para manutencao dos dados na tabela FTDO (Tipos de Documentos) */"
cSQL += Chr(10) + "					execute dbo.pr_TiposDocumentos @cOperacao, @cEmpresa, @cFilial, @cChaveOld, @cX5Chave, @cDescriOld, @cDescriNew, @nPAGREC, @nEDEVOLUCAO"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			else if @cTabSX5 = 'FF' --FF=Titulacao do Professor"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					/* Executa a Procedure para manutencao dos dados na tabela STITULACAO (Titulacao) */"
cSQL += Chr(10) + "					execute dbo.pr_Titulacao @cOperacao, @cEmpresa, @cFilial, @cChaveOld, @cX5Chave, @cDescriOld, @cDescriNew"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "end"
ClsSqlApply("TR_SX5"+alltrim(cEmpresa1),cSQL,TRIGGER)

return aRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCFnUnSQL
Criacao de Functions do tipo "compartilhada" (nao contempla informação de empresa) 
para SGDB tipo MS-SQL SERVER

@author  Denis D. Almeida
@version P10
@since 	 17/06/08
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCFnUnSQL()     
Local cSQL 		:= ""
Local aRet 		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Função para acrescentar espaços e Zeros a direita³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " if exists( select * from dbo.sysobjects where id = object_id(N'[dbo].[padr]') and xtype in (N'FN', N'IF', N'TF') ) "
cSQL += Chr(10) + " begin "
cSQL += Chr(10) + " 	drop function dbo.padr "
cSQL += Chr(10) + " end "
ClsSqlApply("PADR",cSQL,DROP)

cSQL := " create function [dbo].[padr] "
cSQL += Chr(10) + " (  "
cSQL += Chr(10) + " 	@campo varchar(20),  "
cSQL += Chr(10) + " 	@value nvarchar(1000), " 
cSQL += Chr(10) + " 	@nformatnumeric nvarchar(1) = 0, "
cSQL += Chr(10) + " 	@cTabela varchar(6) "
cSQL += Chr(10) + " )  "
cSQL += Chr(10) + " returns nvarchar(1000) "
//Criptografa a function
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + " as "
cSQL += Chr(10) + " /* ___________________________________________________________________________________________ "
cSQL += Chr(10) + " //| objeto:      | padr	- function															  |	 "								
cSQL += Chr(10) + " //  Data criação:| 12/05/2008	 "
cSQL += Chr(10) + " //  hora criação:| 07:00 "
cSQL += Chr(10) + " //  autor:		 | denis dias de almeida	 "
cSQL += Chr(10) + " //  int:		 | microsiga protheus - integração "
cSQL += Chr(10) + " //  objetivo:	 | funcao que acrescenta espaços (à direita) ou zeros (à esquerda conforme  "
cSQL += Chr(10) + " 				 | parametro)  "
cSQL += Chr(10) + " //|___________________________________________________________________________________________| "
cSQL += Chr(10) + " */   "
cSQL += Chr(10) + " Begin "
cSQL += Chr(10) + " 	declare @cmd			varchar(1000) "
cSQL += Chr(10) + " 	declare @lengthnew		int "
cSQL += Chr(10) + " 	declare @lengthant		int "
cSQL += Chr(10) + " 	declare @xtype			nvarchar(128) "
cSQL += Chr(10) + " 	declare @name			nvarchar(128) "
cSQL += Chr(10) + " 	"
cSQL += Chr(10) + " 	select @lengthant = len(@value)	 "
cSQL += Chr(10) + " 	"
cSQL += Chr(10) + " 	select @lengthnew = col.length, @xtype = col.xtype from dbo.syscolumns col, dbo.sysobjects obj "
cSQL += Chr(10) + " 	where col.name = ''+ltrim(rtrim(upper(@campo)))+'' and obj.name = ''+ltrim(rtrim(upper(@cTabela)))+'' and col.id = obj.id"
cSQL += Chr(10) + " 	"
cSQL += Chr(10) + " 	select @name = name from systypes where xtype = @xtype "
cSQL += Chr(10) + " 	"
cSQL += Chr(10) + " 	if( lower(ltrim(rtrim(@name))) ) in ('varchar','char') "
cSQL += Chr(10) + " 		begin "
cSQL += Chr(10) + " 			select @value = @value+replicate(' ', @lengthnew-len(@value)) "
cSQL += Chr(10) + " 		end "
cSQL += Chr(10) + " 	else if( lower(ltrim(rtrim(@name))) ) in ('int','numeric') and ( @nformatnumeric = 1 ) "
cSQL += Chr(10) + " 		begin "
cSQL += Chr(10) + " 			select @lengthnew = @lengthnew "
cSQL += Chr(10) + " 			select @value = replicate('0', @lengthnew-len(@value))+@value "
cSQL += Chr(10) + " 		end "
cSQL += Chr(10) + " 	else "
cSQL += Chr(10) + " 		begin "
cSQL += Chr(10) + " 			select @value = @value "
cSQL += Chr(10) + " 		end "
cSQL += Chr(10) + " 	"
cSQL += Chr(10) + " 	return @value "
cSQL += Chr(10) + " End "
ClsSqlApply("PADR",cSQL,FUN)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Função que força as strings concatenadas em sql a gerar erro³
//³no caso das mesmas retornarem null                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " if exists( select * from dbo.sysobjects where id = object_id(N'[dbo].[success]') and xtype in (N'FN', N'IF', N'TF') ) "
cSQL += Chr(10) + " begin "
cSQL += Chr(10) + " 	drop function dbo.success "
cSQL += Chr(10) + " end "
ClsSqlApply("SUCESS",cSQL,DROP)

cSQL := " create function dbo.success( @cmd varchar(3826) = '' ) " 
cSQL += Chr(10) + " returns varchar(3826) "
//Criptografa a function
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + " as "
cSQL += Chr(10) + " /* ___________________________________________________________________________________________ "
cSQL += Chr(10) + " //| objeto:      | success	- function														  | "
cSQL += Chr(10) + " //  Data criação:| 11/06/2008	 "
cSQL += Chr(10) + " //  hora criação:| 07:00 "
cSQL += Chr(10) + " //  autor:		 | denis dias de almeida	 "
cSQL += Chr(10) + " //  int:		 | microsiga protheus - integração "
cSQL += Chr(10) + " //  objetivo:	 | função que força erros caso o @cmd venha com valor empty ou Null "
cSQL += Chr(10) + " 				 |   "
cSQL += Chr(10) + " //|___________________________________________________________________________________________| "
cSQL += Chr(10) + " */   "
cSQL += Chr(10) + " Begin "
cSQL += Chr(10) + " declare @commandsql varchar(3826)  "
cSQL += Chr(10) + "  "
cSQL += Chr(10) + " if( @cmd = '' ) "
cSQL += Chr(10) + " 	begin "
cSQL += Chr(10) + " 		select @commandsql = '.'  "
cSQL += Chr(10) + " 	end "
cSQL += Chr(10) + " else if( @cmd is null ) "
cSQL += Chr(10) + " 	begin "
cSQL += Chr(10) + " 		select @commandsql = '.' "
cSQL += Chr(10) + " 	end  "
cSQL += Chr(10) + " else if( datalength(@cmd) = 0  ) "
cSQL += Chr(10) + " 	begin "
cSQL += Chr(10) + " 		select @commandsql = '.' "
cSQL += Chr(10) + " 	end  "
cSQL += Chr(10) + " else "
cSQL += Chr(10) + " 	begin "
cSQL += Chr(10) + " 		select @commandsql = @cmd "
cSQL += Chr(10) + " 	end "
cSQL += Chr(10) + "  "
cSQL += Chr(10) + " return @commandsql "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " End " 
ClsSqlApply("SUCESS",cSQL,FUN)
	
Return aRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCTrUnSQL
Criacao de Triggers do tipo "compartilhada" (nao contempla informação de empresa) 
para SGDB tipo MS-SQL SERVER

@author  Denis D. Almeida
@version P10
@since 	 17/06/08
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCTrUnSQL()  
Local cSQL 		:= ""
Local aRet 		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a criação da Trigger TR_Cliente                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " If Object_id ('dbo.TR_Cliente','TR') Is Not Null "
cSQL += Chr(10) + "    Drop Trigger dbo.TR_Cliente"
ClsSqlApply("TR_CLIENTE",cSQL,DROP)

cSQL := "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 08/05/2008"
cSQL += Chr(10) + "-- Description:	Trigger disparada na insercao efetuada pelo RM (CLASSIS.NET)"
cSQL += Chr(10) + "--             	Chama a Procedure pr_Cliente para efetuar manutencao na tabela SA1 do Protheus"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "create trigger dbo.TR_Cliente on dbo.INT_CLIENTE "
//Criptografa a trigger
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
Endif
cSQL += Chr(10) + "   after insert, update "
cSQL += Chr(10) + "as "
cSQL += Chr(10) + "--Declaracao de Variaveis"
cSQL += Chr(10) + "declare @cOperacao varchar(1)"
cSQL += Chr(10) + "declare @nID int"
cSQL += Chr(10) + "declare @cEmpresa varchar(2)"
cSQL += Chr(10) + "declare @cA1_FILIAL varchar(2)"
cSQL += Chr(10) + "declare @cA1_COD varchar("+ ClsTamX3("A1_COD") +")"
cSQL += Chr(10) + "declare @cA1_LOJA varchar(2)"
cSQL += Chr(10) + "declare @cA1_NOME varchar(40)"
cSQL += Chr(10) + "declare @cA1_PESSOA varchar(1)"
cSQL += Chr(10) + "declare @cA1_NREDUZ varchar(20)"
cSQL += Chr(10) + "declare @cA1_END varchar(140)"
cSQL += Chr(10) + "declare @cA1_TIPO varchar(1)"
cSQL += Chr(10) + "declare @cA1_MUN varchar("+ ClsTamX3("A1_MUN")+")"
If cPaisLoc == "MEX"
	cSQL += Chr(10) + "declare @cA1_EST varchar(5)"
	cSQL += Chr(10) + "declare @cA1_ESTC varchar(5)"
	cSQL += Chr(10) + "declare @cA1_ESTE varchar(5)"
Else // "BRA", "PTG", "COL"
	cSQL += Chr(10) + "declare @cA1_EST varchar(2)"
	cSQL += Chr(10) + "declare @cA1_ESTC varchar(2)"
	cSQL += Chr(10) + "declare @cA1_ESTE varchar(2)"
EndIf
cSQL += Chr(10) + "declare @cA1_BAIRRO varchar(30)"
cSQL += Chr(10) + "declare @cA1_ESTADO varchar(20)"
cSQL += Chr(10) + "declare @cA1_CEP varchar(8)"
cSQL += Chr(10) + "declare @cA1_TEL varchar(15)"
cSQL += Chr(10) + "declare @cA1_TELEX varchar(10)"
cSQL += Chr(10) + "declare @cA1_FAX varchar(15)"
cSQL += Chr(10) + "declare @cA1_ENDCOB varchar(140)"
cSQL += Chr(10) + "declare @cA1_PAIS varchar(3)"
cSQL += Chr(10) + "declare @cA1_ENDENT varchar(140)"
cSQL += Chr(10) + "declare @cA1_CONTATO varchar(15)"
cSQL += Chr(10) + "declare @cA1_CGC varchar(14)"
cSQL += Chr(10) + "declare @cA1_INSCR varchar(18)"
cSQL += Chr(10) + "declare @cA1_INSCRM varchar(18)"
cSQL += Chr(10) + "declare @cA1_RG varchar(15)"
cSQL += Chr(10) + "declare @cA1_DTNASC varchar(8)"
cSQL += Chr(10) + "declare @cA1_BAIRROC varchar(30)"
cSQL += Chr(10) + "declare @cA1_CEPC varchar(8)"
cSQL += Chr(10) + "declare @cA1_MUNC varchar(15)"
cSQL += Chr(10) + "declare @cA1_BAIRROE varchar(30)"
cSQL += Chr(10) + "declare @cA1_CEPE varchar(8)"
cSQL += Chr(10) + "declare @cA1_MUNE varchar(15)"
cSQL += Chr(10) + "declare @cA1_EMAIL varchar(30)"
cSQL += Chr(10) + "declare @cA1_MSBLQL varchar(1)"
cSQL += Chr(10) + "declare @cA1_ORIGEM varchar(6)"
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "declare @cA1_COD_MUN varchar(5)"	
EndIf
cSQL += Chr(10) + "declare @cmd nvarchar(1000)"
cSQL += Chr(10) + "declare @cStatusImport varchar(1)"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES")
	//Realiza validacao com FieldPos pois A1_NOMEPESSOA eh um "campo padrao de usuario - UPDMEX"
	cSQL += Chr(10) + "declare @cA1_NOMEPES varchar(20)"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	//Realiza validacao com FieldPos pois A1_NOMEPESSOA eh um "campo padrao de usuario - UPDMEX"
	cSQL += Chr(10) + "declare @cA1_NOMEMAT varchar(20)"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	//Realiza validacao com FieldPos pois A1_NOMEPESSOA eh um "campo padrao de usuario - UPDMEX"
	cSQL += Chr(10) + "declare @cA1_NOMEPAT varchar(20)"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	//Realiza validacao com FieldPos pois A1_NOMEPESSOA eh um "campo padrao de usuario - UPDMEX"
	cSQL += Chr(10) + "declare @cA1_CURP varchar(18)"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	//Realiza validacao com FieldPos pois A1_NOMEPESSOA eh um "campo padrao de usuario - UPDMEX"
	cSQL += Chr(10) + "declare @cA1_NROINT varchar(15)"
EndIf
cSQL += Chr(10) + "declare @cGrupo varchar(2)"
cSQL += Chr(10) + "declare @cPRFilial varchar(12)"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	Select 	@cA1_COD	= CLI_CODIGO,"
cSQL += Chr(10) + "			@cA1_FILIAL = CLI_FILIAL,"
cSQL += Chr(10) + "			@cStatusImport = CLI_STATUSIMPORT"
cSQL += Chr(10) + "		From Inserted"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	--Verifica se o codigo do cliente nao eh (zero)"
cSQL += Chr(10) + "	--Este tratamento foi colocado porque qdo. o cliente eh incluido no CLASSIS (RM)"
cSQL += Chr(10) + "	--eh feito primeiro INSERT com o codigo zero e depois UPDATE com o codigo correto, entao"
cSQL += Chr(10) + "	--a trigger somente ira processar qdo. o codigo o cliente nao for zero"
cSQL += Chr(10) + "	--O mesmo tratamento tambem foi feito pra filial que eh gravada primeiramente como '-1' e depois eh atualizada"
cSQL += Chr(10) + "	if ( (@cA1_FILIAL != '-1') ) and (@cStatusImport = '1')"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			Select "
cSQL += Chr(10) + "				@cOperacao	= CLI_PROCIMPORT,"
cSQL += Chr(10) + "				@nID    	= CLI_ID,"
cSQL += Chr(10) + "				@cEmpresa   = (replicate('0',2-len(convert(varchar,CLI_COLIGADA)))+convert(varchar,CLI_COLIGADA)),"
cSQL += Chr(10) + "				@cA1_LOJA	= '01',"
cSQL += Chr(10) + "				@cA1_NOME	= CLI_NOME,"
cSQL += Chr(10) + "				@cA1_PESSOA = CLI_PESSOA,"
cSQL += Chr(10) + "				@cA1_NREDUZ = CLI_NOMEFANTASIA,"
cSQL += Chr(10) + "				@cA1_END	= CLI_ENDERECO,"
cSQL += Chr(10) + "				@cA1_TIPO	= 'F', --F=Cons. Final"
cSQL += Chr(10) + "				@cA1_MUN	= CLI_CIDADE,"
cSQL += Chr(10) + "				@cA1_EST	= CLI_ESTADO,"
cSQL += Chr(10) + "				@cA1_BAIRRO = CLI_BAIRRO,"
cSQL += Chr(10) + "				@cA1_CEP	= CLI_CEP,"
cSQL += Chr(10) + "				@cA1_TEL	= CLI_TEL,"
cSQL += Chr(10) + "				@cA1_TELEX	= CLI_TELEX,"
cSQL += Chr(10) + "				@cA1_FAX	= CLI_FAX,"
cSQL += Chr(10) + "				@cA1_ENDCOB = CLI_ENDCOB,"
cSQL += Chr(10) + "				@cA1_PAIS	= CLI_IDPAIS,"
cSQL += Chr(10) + "				@cA1_ENDENT = CLI_ENDENTREGA,"
cSQL += Chr(10) + "				@cA1_CONTATO = CLI_CONTATO,"
cSQL += Chr(10) + "				@cA1_CGC	= CLI_CGC,"
cSQL += Chr(10) + "				@cA1_INSCR	= CLI_INSCESTADUAL,"
cSQL += Chr(10) + "				@cA1_INSCRM = CLI_INSCMUNICIPAL,"
cSQL += Chr(10) + "				@cA1_RG		= CLI_RG,"
cSQL += Chr(10) + "				@cA1_DTNASC = Convert(varchar(8), CLI_DTNASC, 112),"
cSQL += Chr(10) + "				@cA1_BAIRROC = CLI_BAIRROCOB,"
cSQL += Chr(10) + "				@cA1_CEPC	= CLI_CEPCOB,"
cSQL += Chr(10) + "				@cA1_MUNC	= CLI_CIDADECOB,"
cSQL += Chr(10) + "				@cA1_ESTC	= CLI_ESTCOB,"
cSQL += Chr(10) + "				@cA1_BAIRROE = CLI_BAIRROENTR,"
cSQL += Chr(10) + "				@cA1_CEPE	= CLI_CEPENTR,"
cSQL += Chr(10) + "				@cA1_MUNE	= CLI_CIDADEENTR,"
cSQL += Chr(10) + "				@cA1_ESTE	= CLI_ESTENTR,"
cSQL += Chr(10) + "				@cA1_EMAIL	= CLI_EMAIL,"
cSQL += Chr(10) + "				@cA1_MSBLQL = (case CLI_ATIVO when '1' then '2' else '1' end),"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES")
	//Realiza validacao com FieldPos pois A1_NOMEPESSOA eh um "campo padrao de usuario - UPDMEX"
	cSQL += Chr(10) + "				@cA1_NOMEPES  = CLI_PRIMEIRONOME,"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	//Realiza validacao com FieldPos pois A1_NOMEPESSOA eh um "campo padrao de usuario - UPDMEX"
	cSQL += Chr(10) + "				@cA1_NOMEMAT = CLI_SOBRENOMEMAE,"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	//Realiza validacao com FieldPos pois A1_NOMEPESSOA eh um "campo padrao de usuario - UPDMEX"
	cSQL += Chr(10) + "				@cA1_NOMEPAT = CLI_SOBRENOMEPAI,"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	//Realiza validacao com FieldPos pois A1_NOMEPESSOA eh um "campo padrao de usuario - UPDMEX"
	cSQL += Chr(10) + "				@cA1_CURP = CLI_CURP,"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	//Realiza validacao com FieldPos pois A1_NOMEPESSOA eh um "campo padrao de usuario - UPDMEX"
	cSQL += Chr(10) + "				@cA1_NROINT = CLI_NROINT,"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "				@cA1_COD_MUN = CLI_CODMUN,"
EndIf
cSQL += Chr(10) + "				@cA1_ORIGEM =  CLI_ROTGRAVA,"
cSQL += Chr(10) + "				@cGrupo = CLI_GRUPO,"
cSQL += Chr(10) + "				@cPRFilial =  CLI_PRFILIAL"
cSQL += Chr(10) + "				From Inserted"
cSQL += Chr(10) + "				"
cSQL += Chr(10) + "			--Busca a descricao do estado"
cSQL += Chr(10) + "			if @cGrupo = null
cSQL += Chr(10) + "				begin
cSQL += Chr(10) + "					set @cmd = '(select @cA1_ESTADO = X5_DESCRI from SX5'+@cEmpresa+'0 where X5_TABELA = ''12'' and X5_CHAVE = '''+@cA1_EST+''' and D_E_L_E_T_ = '' '')'"
cSQL += Chr(10) + "				end
cSQL += Chr(10) + "			else
cSQL += Chr(10) + "				begin
cSQL += Chr(10) + "					set @cmd = '(select @cA1_ESTADO = X5_DESCRI from SX5'+@cGrupo+'0 where X5_TABELA = ''12'' and X5_CHAVE = '''+@cA1_EST+''' and D_E_L_E_T_ = '' '')'"
cSQL += Chr(10) + "				end
cSQL += Chr(10) + "			exec sp_executesql @cmd,N'@cA1_ESTADO varchar(20) output',@cA1_ESTADO output"
cSQL += Chr(10) + "			set @cA1_ESTADO = isnull(@cA1_ESTADO, ' ')"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			--valida a origem se veio do protheus"
cSQL += Chr(10) + "			If (@cA1_ORIGEM = 'S') OR (@cA1_ORIGEM = 'SINCRO')"
cSQL += Chr(10) + "				/* Executa Procedure para efetuar manutencao na tabela SA1 */"
cSQL += Chr(10) + "				execute dbo.pr_Cliente @cOperacao,@nID,@cEmpresa,@cA1_FILIAL,@cA1_COD,@cA1_LOJA,@cA1_NOME,@cA1_PESSOA,@cA1_NREDUZ,@cA1_END,@cA1_TIPO,@cA1_MUN,@cA1_EST,"
cSQL += Chr(10) + "										@cA1_ESTC,@cA1_ESTE,@cA1_BAIRRO,@cA1_ESTADO,@cA1_CEP,@cA1_TEL,@cA1_TELEX,@cA1_FAX,@cA1_ENDCOB,@cA1_PAIS,@cA1_ENDENT,@cA1_CONTATO,"
cSQL += Chr(10) + "										@cA1_CGC,@cA1_INSCR,@cA1_INSCRM,@cA1_RG,@cA1_DTNASC,@cA1_BAIRROC,@cA1_CEPC,@cA1_MUNC,@cA1_BAIRROE,@cA1_CEPE,@cA1_MUNE,@cA1_EMAIL,"
cSQL += Chr(10) + "										@cA1_MSBLQL,@cA1_ORIGEM"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES")
	cSQL += ","
	cSQL += Chr(10) + "									@cA1_NOMEPES"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += ","
	cSQL += Chr(10) + "									@cA1_NOMEMAT"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += ","
	cSQL += Chr(10) + "									@cA1_NOMEPAT"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += ","
	cSQL += Chr(10) + "									@cA1_CURP"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += ","
	cSQL += Chr(10) + "									@cA1_NROINT"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += ","
	cSQL += Chr(10) + "									@cA1_COD_MUN"
EndIf
cSQL += Chr(10) + ",@cGrupo,@cPRFilial"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "		"
cSQL += Chr(10) + "end"
ClsSqlApply("TR_CLIENTE",cSQL,TRIGGER)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a criação da Trigger TR_ContasReceber           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " If Object_id ('dbo.TR_ContasReceber','TR') Is Not Null "
cSQL += Chr(10) + "    Drop Trigger dbo.TR_ContasReceber "
ClsSqlApply("TR_CONTASRECEBER",cSQL,DROP)

cSQL := "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 29/05/2008"
cSQL += Chr(10) + "-- Description:	Trigger disparada na insercao efetuada pelo RM (CLASSIS.NET)"
cSQL += Chr(10) + "--             	Chama a Procedure pr_ContasReceber para efetuar manutencao na tabela SE1 do Protheus"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "create trigger dbo.TR_ContasReceber "
cSQL += Chr(10) + "   on dbo.INT_TITULO "
//Criptografa a trigger
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
Endif
cSQL += Chr(10) + "   after insert, update "
cSQL += Chr(10) + "as "
cSQL += Chr(10)  
cSQL += Chr(10) + "begin "
cSQL += Chr(10)  
cSQL += Chr(10) + "	--Declaracao de Variaveis"
cSQL += Chr(10) + "	declare @cOperacao varchar(1)"
cSQL += Chr(10) + "	declare @nID int"
cSQL += Chr(10) + "	declare @cEmpresa varchar(2)"
cSQL += Chr(10) + "	declare @nColigada int "
cSQL += Chr(10) + "	declare @cE1_FILIAL varchar(12)"
cSQL += Chr(10) + "	declare @cE1_PREFIXO varchar(3)"
cSQL += Chr(10) + "	declare @cE1_NUM varchar(9)"
cSQL += Chr(10) + "	declare @cE1_NRDOC varchar(23)"
cSQL += Chr(10) + "	declare @nE1_IDLAN float"
cSQL += Chr(10) + "	declare @cE1_PARCELA varchar(2)"
cSQL += Chr(10) + "	declare @cE1_TIPO varchar(3)"
cSQL += Chr(10) + "	declare @cE1_NATUREZ varchar(10)"
cSQL += Chr(10) + "	declare @cE1_CLIENTE varchar("+ ClsTamX3("A1_COD") +")"
cSQL += Chr(10) + "	declare @cE1_LOJA varchar(2)"
cSQL += Chr(10) + "	declare @cE1_NOMCLI varchar(20)"
cSQL += Chr(10) + "	declare @cE1_EMISSAO varchar(8)"
cSQL += Chr(10) + "	declare @cE1_VENCTO varchar(8)"
cSQL += Chr(10) + "	declare @cE1_VENCREA varchar(8)"
cSQL += Chr(10) + "	declare @nE1_VALOR float"
cSQL += Chr(10) + "	declare @cE1_BAIXA varchar(8)"
cSQL += Chr(10) + "	declare @cE1_HIST varchar(255)"
cSQL += Chr(10) + "	declare @cE1_CCD varchar(9)"
cSQL += Chr(10) + "	declare @cE1_SITUACA varchar(1)"
cSQL += Chr(10) + "	declare @nE1_SALDO float"
cSQL += Chr(10) + "	declare @nE1_DECRESC float"
cSQL += Chr(10) + "	declare @nE1_MULTA float"
cSQL += Chr(10) + "	declare @nE1_MULTDIA float"
cSQL += Chr(10) + "	declare @nE1_JUROS float"
cSQL += Chr(10) + "	declare @nE1_VALLIQ float"
cSQL += Chr(10) + "	declare @cE1_VENCORI varchar(8)"
cSQL += Chr(10) + "	declare @nE1_VALJUR float"
cSQL += Chr(10) + "	declare @nE1_PORCJUR float"
cSQL += Chr(10) + "	declare @nE1_MOEDA float"
cSQL += Chr(10) + "	declare @nE1_VLCRUZ float"
cSQL += Chr(10) + "	declare @cE1_STATUS varchar(1)"
cSQL += Chr(10) + "	declare @cE1_ORIGEM varchar(8)"
cSQL += Chr(10) + "	declare @cE1_NUMRA varchar(20)"
cSQL += Chr(10) + "	declare @nE1_VLBOLSA float"
cSQL += Chr(10) + "	declare @nE1_IDAPLIC float"
cSQL += Chr(10) + "	declare @nE1_VLMULTA float"
cSQL += Chr(10) + "	declare @cTIT_STATUS varchar(1)"
cSQL += Chr(10) + "	declare @cRotGrava varchar(6)"
cSQL += Chr(10) + "	declare @cSimbolo varchar(10)"
cSQL += Chr(10) + "	declare @cmd nvarchar(1000)"
cSQL += Chr(10) + "	declare @cTabela varchar(6)"
cSQL += Chr(10) + "	declare @cE1_ITEMD varchar(9) --Item contabil"
cSQL += Chr(10) + "	declare @cE1_CLVLDB varchar(9) --Classe de valor"
cSQL += Chr(10) + "	declare @cSTATUSIMPORT varchar(1)"
cSQL += Chr(10) + "	declare @nE1_VLBOLP float"
cSQL += Chr(10) + "	declare @cE1_PORTADO varchar(3)"
cSQL += Chr(10) + "	declare @cE1_AGEDEP varchar(5)"
cSQL += Chr(10) + "	declare @cE1_CONTA varchar(10)"
cSQL += Chr(10) + "	declare @cE1_NUMBCO varchar(20)"
cSQL += Chr(10) + "	declare @cE1_SERVICO varchar(10)"
cSQL += Chr(10) + "	declare @nE1_IDBOLET float"
cSQL += Chr(10) + "	declare @nE1_NUMINSC float"
cSQL += Chr(10) + "	declare @nE1_PROCEL float"
cSQL += Chr(10) + "	declare @cGrupo varchar(2)"
cSQL += Chr(10) + "	declare @cPRfilial varchar(12)"
If ClsVersion("TIT_VALORFIES")
	cSQL += Chr(10) + "	declare @nE1_VLFIES float"
EndIf
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "	declare @cE1_TURMA varchar(20)"
EndIf
If ClsVersion("TIT_IDPARCELA")
	cSQL += Chr(10) + "	declare @cIDPARCELA int "
EndIf
cSQL += Chr(10) + "	declare @cFILIALCTO varchar(2)"
cSQL += Chr(10) + "	declare @cMoeda varchar(2)"
If ClsVersion("TIT_PRODUTO")
	cSQL += Chr(10) + "	declare @cE1_PRODUTO varchar(15)"
EndIf
If ClsVersion("TIT_NENSINO")
	cSQL += Chr(10) + "	declare @nE1_NIVENS float"
EndIf
If ClsVersion("TIT_PLNPAG")
	cSQL += Chr(10) + "	declare @cE1_PLNPAG varchar(10)"
EndIf
cSQL += Chr(10)  
cSQL += Chr(10) + "	--Coleta qual a rotina de gravacao"
cSQL += Chr(10) + "	Select @cRotGrava = TIT_ROTGRAVA,@cSTATUSIMPORT = TIT_STATUSIMPORT	From Inserted"
cSQL += Chr(10)
cSQL += Chr(10) + "	--Somente executa o processamento do restante da trigger, se a inclusao na tabela foi feita atraves do CLASSIS.NET ou BIBLIOS (RM)"
cSQL += Chr(10) + "	if ((@cRotGrava = 'S') or (@cRotGrava = 'L') or (@cRotGrava = 'SINCRO') ) and (@cSTATUSIMPORT = '1') --Verifica se a inclusao na tabela INT_TITULO foi feita atraves do CLASSIS.NET (RM)"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			Select "
cSQL += Chr(10) + "			@cOperacao	= TIT_PROCIMPORT,"
cSQL += Chr(10) + "			@nID    	= TIT_ID,"
cSQL += Chr(10) + "			@cTIT_STATUS = TIT_STATUS,"
cSQL += Chr(10) + "			@nColigada  = TIT_COLIGADA,"
cSQL += Chr(10) + "			@cEmpresa   = convert(varchar,convert(int,TIT_COLIGADA)),"
cSQL += Chr(10) + "			@cE1_FILIAL = TIT_FILIAL,"
cSQL += Chr(10) + "			@cE1_PREFIXO = TIT_PREFIXO,"
cSQL += Chr(10) + "			@cE1_NUM    = TIT_IDTITULO,"
cSQL += Chr(10) + "			@cE1_NRDOC  = TIT_NRDOC,"
cSQL += Chr(10) + "			@nE1_IDLAN  = TIT_IDLAN,"
cSQL += Chr(10) + "			@cE1_PARCELA = TIT_PARCELA,"
cSQL += Chr(10) + "			@cE1_TIPO   = TIT_TIPO,"
cSQL += Chr(10) + "			@cE1_NATUREZ = TIT_NATUREZA,"
cSQL += Chr(10) + "			@cE1_CLIENTE = TIT_CLIENTE,"
cSQL += Chr(10) + "			@cE1_LOJA    = '01',"
cSQL += Chr(10) + "			@cE1_NOMCLI  = TIT_NOMECLI,"
cSQL += Chr(10) + "			@cE1_EMISSAO = Convert(varchar(8), TIT_EMISSAO, 112),"
cSQL += Chr(10) + "			@cE1_VENCTO  = Convert(varchar(8), TIT_VENCIMENTO, 112),"
cSQL += Chr(10) + "			@cE1_VENCREA = Convert(varchar(8), TIT_VENCIMENTO, 112),"
cSQL += Chr(10) + "			@nE1_VALOR   = TIT_VALOR,"
cSQL += Chr(10) + "			@cE1_BAIXA   = ' ',"
cSQL += Chr(10) + "			@cE1_HIST    = TIT_HISTORICO,"
cSQL += Chr(10) + "			@cE1_CCD     = TIT_CENTROCUSTO,"
cSQL += Chr(10) + "			@cE1_SITUACA = '0', --0=Em Carteira"
cSQL += Chr(10) + "			@nE1_DECRESC = TIT_DESCONTO,"
cSQL += Chr(10) + "			@nE1_MULTA   = TIT_MULTA,"
cSQL += Chr(10) + "			@nE1_MULTDIA = TIT_MULTADIA,"
cSQL += Chr(10) + "			@nE1_JUROS   = TIT_JUROS,"
cSQL += Chr(10) + "			@nE1_VALLIQ  = TIT_VALORBAIXADO,"
cSQL += Chr(10) + "			@cE1_VENCORI = Convert(varchar(8), TIT_VENCIMENTO, 112),"
cSQL += Chr(10) + "			@nE1_VALJUR  = TIT_JUROS,"
cSQL += Chr(10) + "			@nE1_PORCJUR = TIT_JUROSDIA,"
cSQL += Chr(10) + "			@cSimbolo	 = RTRIM(TIT_MOEDA),"
cSQL += Chr(10) + "			@nE1_VLCRUZ  = TIT_VALOR,"
cSQL += Chr(10) + "			@cE1_STATUS  = TIT_STATUS,"
cSQL += Chr(10) + "			@cE1_ORIGEM  = TIT_ORIGEM, --S=Indica que a gravacao eh originária do Classis"
cSQL += Chr(10) + "			@cE1_NUMRA   = TIT_NUMRA,"
cSQL += Chr(10) + "			@nE1_VLBOLSA = TIT_VALORBOLSA,"
cSQL += Chr(10) + "			@nE1_IDAPLIC = TIT_IDHABILITACAOFILIAL,"
cSQL += Chr(10) + "			@nE1_VLMULTA = TIT_MULTA,"
cSQL += Chr(10) + "			@cE1_ITEMD	 = TIT_ITEMCONTABIL,"
cSQL += Chr(10) + "			@cE1_CLVLDB  = TIT_CLASSEVALOR,"
cSQL += Chr(10) + "			@nE1_VLBOLP  = TIT_VALORBOLSAPONT,"
cSQL += Chr(10) + "			@cE1_PORTADO = TIT_BANCO,"
cSQL += Chr(10) + "			@cE1_AGEDEP  = TIT_AGENCIA,"
cSQL += Chr(10) + "			@cE1_CONTA   = TIT_CONTABCO,"
cSQL += Chr(10) + "			@cE1_NUMBCO  = TIT_NOSSONUMERO,"
cSQL += Chr(10) + "			@cE1_SERVICO = TIT_SERVICO,"
cSQL += Chr(10) + "			@nE1_IDBOLET = TIT_IDBOLETO,"
cSQL += Chr(10) + "			@nE1_PROCEL  = TIT_PROCEL,"
If ClsVersion("TIT_IDPARCELA")
	cSQL += Chr(10) + "			@cIDPARCELA  = TIT_IDPARCELA,"
EndIf
cSQL += Chr(10) + "			@nE1_NUMINSC = TIT_NUMEROINSC"
If ClsVersion("TIT_VALORFIES")
	cSQL += ","
	cSQL += Chr(10) + "			@nE1_VLFIES  = TIT_VALORFIES"
EndIf
If ClsVersion("TIT_TURMA")
	cSQL += ","
	cSQL += Chr(10) + "			@cE1_TURMA   = TIT_TURMA"
EndIf
If ClsVersion("TIT_PRODUTO")
	cSQL += ","
	cSQL += Chr(10) + "			@cE1_PRODUTO = TIT_PRODUTO"
EndIf
If ClsVersion("TIT_NENSINO")
	cSQL += ","
	cSQL += Chr(10) + "			@nE1_NIVENS  = TIT_NENSINO"
EndIf
If ClsVersion("TIT_PLNPAG")
	cSQL += ","
	cSQL += Chr(10) + "			@cE1_PLNPAG  = TIT_PLNPAG"
EndIf
cSQL += ","
cSQL += Chr(10) + "			@cGrupo		= TIT_GRUPO,"
cSQL += Chr(10) + "			@cPRFilial		= TIT_PRFILIAL"
cSQL += Chr(10) + "			From Inserted"
cSQL += Chr(10)
cSQL += Chr(10) + "			--Cancelamento do titulo atraves do Classis"
cSQL += Chr(10) + "			if (@cOperacao = 'C') "
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					Select @cE1_BAIXA = Convert(varchar(8), TIT_DATABAIXA, 112)From Inserted"
cSQL += Chr(10) + "			end"
cSQL += Chr(10)
cSQL += Chr(10) + "			--Define o zero a esquerda do codigo da empresa    "
cSQL += Chr(10) + "			if len(@cEmpresa) = 1"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					set @cEmpresa = '0'+@cEmpresa"
cSQL += Chr(10) + "				end"
cSQL += Chr(10)
cSQL += Chr(10) + "			--Define o nome da tabela SE1    "
cSQL += Chr(10) + "			set @cTabela = 'SE1'+@cEmpresa+'0'"
cSQL += Chr(10)
cSQL += Chr(10) + "			set @cE1_BAIXA = (select dbo.padr('E1_BAIXA', @cE1_BAIXA, NULL, @cTabela))"
cSQL += Chr(10)
cSQL += Chr(10) + "			if @cGrupo IS NOT NULL and len(rtrim(ltrim(@cGrupo))) > 0"
cSQL += Chr(10) + "			begin"
cSQL += Chr(10)
cSQL += Chr(10) + "				--Busca a filial correta (compartilhada ou exclusiva)"
cSQL += Chr(10) + "				exec dbo.pr_INT_XFILIAL	@cGrupo, 'CTO', @cPRfilial, @cFILIALCTO output"
cSQL += Chr(10)
cSQL += Chr(10) + "				--Define o nome da tabela CTO"
cSQL += Chr(10) + "				set @cTabela = 'CTO'+@cGrupo+'0'"
cSQL += Chr(10)
cSQL += Chr(10) + "			end	"
cSQL += Chr(10) + "			Else"
cSQL += Chr(10) + "			begin"
cSQL += Chr(10)
cSQL += Chr(10) + "				--Busca a filial correta (compartilhada ou exclusiva)"
cSQL += Chr(10) + "				exec dbo.pr_INT_XFILIAL	@cEmpresa, 'CTO', @cE1_FILIAL, @cFILIALCTO output"
cSQL += Chr(10)
cSQL += Chr(10) + "				--Define o nome da tabela CTO"
cSQL += Chr(10) + "				set @cTabela = 'CTO'+@cEmpresa+'0'"
cSQL += Chr(10) + "				set @cGrupo = NUll"
cSQL += Chr(10)
cSQL += Chr(10) + "			end"
cSQL += Chr(10)
cSQL += Chr(10) + "			--Busca o Codigo da Moeda"
cSQL += Chr(10) + "			set @cmd = 'select @cMoeda = CTO_MOEDA '"
cSQL += Chr(10) + "			set @cmd = @cmd + ' from '+@cTabela"
cSQL += Chr(10) + "			set @cmd = @cmd + ' where CTO_FILIAL = '''+@cFILIALCTO+''' and  CTO_SIMB = '''+@cSimbolo+''' and D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "			exec sp_executesql @cmd,N'@cMoeda varchar(2) output',@cMoeda output"
cSQL += Chr(10)
cSQL += Chr(10) + "			--Define o codigo da moeda"
cSQL += Chr(10) + "			set @nE1_MOEDA = convert(float,@cMoeda)"
cSQL += Chr(10)
cSQL += Chr(10) + "			--Verifica se o titulo estah baixado"
cSQL += Chr(10) + "			if (@cTIT_STATUS = 'B') "
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					set @nE1_SALDO = 0"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			else"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					set @nE1_SALDO = @nE1_VALOR"
cSQL += Chr(10) + "				end"
cSQL += Chr(10)
cSQL += Chr(10) + "			--commit"
cSQL += Chr(10) + "			--Define o valor de juros do titulo"
cSQL += Chr(10) + "			set @nE1_VALJUR = @nE1_PORCJUR * @nE1_VALOR / 100 "
cSQL += Chr(10)
cSQL += Chr(10) + "			SET ARITHABORT ON"
cSQL += Chr(10) + "			SET QUOTED_IDENTIFIER ON"
cSQL += Chr(10)
cSQL += Chr(10) + "			--Executa Procedure para efetuar manutencao na tabela SE1"
cSQL += Chr(10) + "			execute dbo.pr_ContasReceber @cOperacao, @nID, @cEmpresa, @cE1_FILIAL, @cE1_PREFIXO, "
cSQL += Chr(10) + "								@cE1_NUM, @cE1_NRDOC, @nE1_IDLAN, @cE1_PARCELA, @cE1_TIPO, "
cSQL += Chr(10) + "								@cE1_NATUREZ, @cE1_CLIENTE, @cE1_LOJA, @cE1_NOMCLI, @cE1_EMISSAO, "
cSQL += Chr(10) + "								@cE1_VENCTO, @cE1_VENCREA, @nE1_VALOR, @cE1_BAIXA, @cE1_HIST, "
cSQL += Chr(10) + "								@cE1_CCD, @cE1_SITUACA, @nE1_SALDO, @nE1_DECRESC, @nE1_MULTA, "
cSQL += Chr(10) + "								@nE1_MULTDIA, @nE1_JUROS, @nE1_VALLIQ, @cE1_VENCORI, @nE1_VALJUR, "
cSQL += Chr(10) + "								@nE1_PORCJUR, @nE1_MOEDA, @nE1_VLCRUZ, @cE1_STATUS, @cE1_ORIGEM, "
cSQL += Chr(10) + "								@cE1_NUMRA, @nE1_VLBOLSA, @nE1_IDAPLIC, @nE1_VLMULTA, @cE1_ITEMD, "
cSQL += Chr(10) + "								@cE1_CLVLDB, @nE1_VLBOLP, @cE1_PORTADO, @cE1_AGEDEP, @cE1_CONTA,"
cSQL += Chr(10) + "								@cE1_NUMBCO, @cE1_SERVICO, @nE1_IDBOLET, @nE1_NUMINSC, @nE1_PROCEL"
If ClsVersion("TIT_VALORFIES")
	//So passa o parametro caso seja uma versao que contempla este campo
	cSQL += ","
	cSQL += Chr(10) + "								@nE1_VLFIES "
EndIf
If ClsVersion("TIT_TURMA")
	//So passa o parametro caso seja uma versao que contempla este campo
	cSQL += ","
	cSQL += Chr(10) + "								@cE1_TURMA "
EndIf
If ClsVersion("TIT_PRODUTO")
	//So passa o parametro caso seja uma versao que contempla este campo
	cSQL += ","
	cSQL += Chr(10) + "								@cE1_PRODUTO "
EndIf
If ClsVersion("TIT_NENSINO")
	//So passa o parametro caso seja uma versao que contempla este campo
	cSQL += ","
	cSQL += Chr(10) + "								@nE1_NIVENS "
EndIf
If ClsVersion("TIT_PLNPAG")
	//So passa o parametro caso seja uma versao que contempla este campo
	cSQL += ","
	cSQL += Chr(10) + "								@cE1_PLNPAG "
EndIf
cSQL += ","
cSQL += Chr(10) + "								@cGrupo,@cPRFilial "
cSQL += Chr(10)
cSQL += Chr(10)
If ClsVersion("TIT_TURMA") .and. ClsVersion("TIT_IDPARCELA")
	cSQL += Chr(10) + "			--Executa Procedure para atualizar campos de desconto condicional na SE1"
	cSQL += Chr(10) + "			execute dbo.pr_CalcDescontoCond @cEmpresa, @nColigada, @nID, @cOperacao, @cE1_FILIAL, @cE1_PREFIXO,"
	cSQL += Chr(10) + "								@cE1_NUM, @cE1_PARCELA,	@cE1_TIPO, @nE1_IDLAN, @cE1_NUMRA, @cE1_TURMA, @cIDPARCELA,"
	cSQL += Chr(10) + "								@cGrupo,@cPRFilial "
EndIf
cSQL += Chr(10)
cSQL += Chr(10) + "			SET ARITHABORT OFF"
cSQL += Chr(10) + "			SET QUOTED_IDENTIFIER OFF"
cSQL += Chr(10)
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "end"
ClsSqlApply("TR_CONTASRECEBER",cSQL,TRIGGER)

return aRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCSPUnSQL
Criacao de Procedures do tipo "compartilhada" (nao contempla informação de empresa) 
para SGDB tipo MS-SQL SERVER

@author  Denis D. Almeida
@version P10
@since 	 17/06/08
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCSPUnSQL()
Local cSQL 		:= ""
Local aRet 		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Procedure pr_IsLogDebug caso ainda nao exista      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " if exists( select name from sysobjects where name = N'pr_IsLogDebug' and type = 'P' )"
cSQL += Chr(10) + " begin"    
cSQL += Chr(10) + " 	drop procedure dbo.pr_IsLogDebug"
cSQL += Chr(10) + " end"
ClsSqlApply("PR_ISLOGDEBUG",cSQL,DROP)

cSQL := ""
cSQL += Chr(10) + "-- =================================================================================="
cSQL += Chr(10) + "-- Author:	Cesar A. Bianchi"
cSQL += Chr(10) + "-- Date:		05/08/2011"
cSQL += Chr(10) + "-- Description:	Realiza o print no console do Microsoft SQL Server Management Studio."
cSQL += Chr(10) + "-- =================================================================================="
cSQL += Chr(10) + ""
cSQL += Chr(10) + "CREATE PROCEDURE [dbo].[pr_IsLogDebug]"
cSQL += Chr(10) + " (  "
cSQL += Chr(10) + " 	@cMsg VARCHAR(MAX)"
cSQL += Chr(10) + " )  "
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + " AS"
cSQL += Chr(10) + " "
cSQL += Chr(10) + " BEGIN  "
cSQL += Chr(10) + " 	DECLARE @cDebugIsOn		VARCHAR(1)"
cSQL += Chr(10) + " 	DECLARE @cApp			VARCHAR(255)"
cSQL += Chr(10) + " 	"
cSQL += Chr(10) + " 	/*LIGA & DESLIGA LOG*/"
cSQL += Chr(10) + " 	SET @cDebugIsOn = 'S'"
cSQL += Chr(10) + " 	SET @cApp = APP_NAME()"
cSQL += Chr(10) + ""
cSQL += Chr(10) + " 	/*VALDIDA SE DEVE PASSAR PELO DEBUG-MODE*/"
cSQL += Chr(10) + " 	IF (@cApp = 'Microsoft SQL Server Management Studio - Query' AND @cDebugIsOn = 'S')"
cSQL += Chr(10) + " 		BEGIN "
cSQL += Chr(10) + " 			SET @cMsg = CONVERT(VARCHAR(20), GetDate(), 120) + ' - ' + LTRIM(RTRIM(@cMsg))"
cSQL += Chr(10) + " 			PRINT @cMsg"
cSQL += Chr(10) + " 		END"
cSQL += Chr(10) + " END"
cSQL += Chr(10) + ""
ClsSqlApply("PR_ISLOGDEBUG",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Procedure pr_INT_Aspas caso ainda nao exista       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " if exists( select name from sysobjects where name = N'pr_INT_Aspas' and type = 'P' )"
cSQL += Chr(10) + " begin"    
cSQL += Chr(10) + " 	drop procedure dbo.pr_INT_Aspas"
cSQL += Chr(10) + " end"
ClsSqlApply("PR_INT_ASPAS",cSQL,DROP)

cSQL := "create procedure dbo.pr_INT_Aspas"
cSQL += Chr(10) + " ("
cSQL += Chr(10) + "	@cString varchar(500) output"
cSQL += Chr(10) + " )"
cSQL += Chr(10) + " "
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + " "
cSQL += Chr(10) + "as"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "/* __________________________________________________________________________________________"
cSQL += Chr(10) + "//| objeto:      | pr_INT_Aspas	- procedure									          		|"
cSQL += Chr(10) + "//| data criação:| 04/12/2008                                								|"
cSQL += Chr(10) + "//| hora criação:| 07:00																   		|"
cSQL += Chr(10) + "//| autor:	    | Alberto Deviciente    											    	|"
cSQL += Chr(10) + "//| Uso:			| microsiga protheus - integração											|"
cSQL += Chr(10) + "//| objetivo:	| Tratamento de String com apostrofo                               			|"
cSQL += Chr(10) + "//|__________________________________________________________________________________________|"
cSQL += Chr(10) + "*/  "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	declare @cStringOri varchar(500)"
cSQL += Chr(10) + "	declare @cAux varchar(500)"
cSQL += Chr(10) + "	declare @nPos  int"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	set @cStringOri = @cString"
cSQL += Chr(10) + "	set @cAux = ''"
cSQL += Chr(10) + "	set @nPos = 1"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	while @nPos > 0"
cSQL += Chr(10) + "	begin"
cSQL += Chr(10) + "		set @nPos = charindex('''',@cStringOri)"
cSQL += Chr(10) + "		if @nPos > 0"
cSQL += Chr(10) + "			begin"
cSQL += Chr(10) + "				set @cAux = @cAux+SubString(@cStringOri,1,@nPos)+''''"
cSQL += Chr(10) + "				set @cStringOri = SubString(@cStringOri,@nPos+1,500)"
cSQL += Chr(10) + "			end"
cSQL += Chr(10) + "		else"
cSQL += Chr(10) + "			begin"
cSQL += Chr(10) + "				set @cAux = @cAux+SubString(@cStringOri,1,500)"
cSQL += Chr(10) + "			end"
cSQL += Chr(10) + "	end"
cSQL += Chr(10) + "	set @cString = @cAux --Retorno"
cSQL += Chr(10) + "end"
ClsSqlApply("PR_INT_ASPAS",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Procedure pr_INT_XFILIAL caso ainda nao exista     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " if exists( select name from sysobjects where name = N'pr_INT_XFILIAL' and type = 'P' )"
cSQL += Chr(10) + " begin"    
cSQL += Chr(10) + " 	drop procedure dbo.pr_INT_XFILIAL"
cSQL += Chr(10) + " end"
ClsSqlApply("PR_INT_XFILIAL",cSQL,DROP)

cSQL := "create procedure dbo.pr_INT_XFILIAL"
cSQL += Chr(10) + " (" 
cSQL += Chr(10) + "	@cEmpresa varchar(2),"
cSQL += Chr(10) + "	@cAlias varchar(3),"
cSQL += Chr(10) + "	@cFil_Corrente varchar(12),"
cSQL += Chr(10) + "	@cFil_Ret varchar(12) output	"
cSQL += Chr(10) + "  ) "
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + "as"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "declare @cmd nvarchar(200)"
cSQL += Chr(10) + "declare @nCount int"
cSQL += Chr(10) + "declare @nTamSub int"
cSQL += Chr(10) + "declare @nTotSub int"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	set @cEmpresa = rtrim(ltrim(@cEmpresa))"
cSQL += Chr(10) + "	if (len(@cEmpresa) = 1)"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			set @cEmpresa = '0' + @cEmpresa"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	if (len(@cFil_Corrente) = 2)"
cSQL += Chr(10) + "	begin"
cSQL += Chr(10) + "		set @cmd = 'SELECT @nCount = (ISNULL(COUNT(*), 0)) FROM SX2'+@cEmpresa+'0 WHERE X2_CHAVE  = '''+@cAlias+''' AND X2_MODO = ''E'''
cSQL += Chr(10) + "		exec sp_executesql @cmd,N'@nCount int output',@nCount output"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "		if @nCount > 0"
cSQL += Chr(10) + "			begin"
cSQL += Chr(10) + "				set @cFil_Ret = @cFil_Corrente"
cSQL += Chr(10) + "			end"
cSQL += Chr(10) + "		else"
cSQL += Chr(10) + "			begin"
cSQL += Chr(10) + "				set @cFil_Ret = '  '"
cSQL += Chr(10) + "			end"
cSQL += Chr(10) + "	end"
cSQL += Chr(10) + "	else"
cSQL += Chr(10) + "	begin"
cSQL += Chr(10) + "		set @cmd = 'SELECT @nCount = (ISNULL(COUNT(*), 0)) FROM SX2'+@cEmpresa+'0 WHERE X2_CHAVE  = '''+@cAlias+''' AND X2_MODOEMP = ''E'''"
cSQL += Chr(10) + "		exec sp_executesql @cmd,N'@nCount int output',@nCount output"
cSQL += Chr(10) + "	"			
cSQL += Chr(10) + "		set @nTotSub = 0"
cSQL += Chr(10) + "		if @nCount > 0"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			set @cmd = 'SELECT @nTamSub = X2_TAMEMP FROM SX2'+@cEmpresa+'0 WHERE X2_CHAVE  = '''+@cAlias+''''"
cSQL += Chr(10) + "			exec sp_executesql @cmd,N'@nTamSub int output',@nTamSub output"
cSQL += Chr(10) + "	"				
cSQL += Chr(10) + "			set @nTotSub = @nTamSub"
cSQL += Chr(10) + "	"				
cSQL += Chr(10) + "			set @cmd = 'SELECT @nCount = (ISNULL(COUNT(*), 0)) FROM SX2'+@cEmpresa+'0 WHERE X2_CHAVE  = '''+@cAlias+''' AND X2_MODOUN = ''E'''"
cSQL += Chr(10) + "			exec sp_executesql @cmd,N'@nCount int output',@nCount output"
cSQL += Chr(10) + "	"			
cSQL += Chr(10) + "			if @nCount > 0"
cSQL += Chr(10) + "			begin"
cSQL += Chr(10) + "				set @cmd = 'SELECT @nTamSub = X2_TAMUN FROM SX2'+@cEmpresa+'0 WHERE X2_CHAVE  = '''+@cAlias+''''"
cSQL += Chr(10) + "				exec sp_executesql @cmd,N'@nTamSub int output',@nTamSub output"
cSQL += Chr(10) + "	"					
cSQL += Chr(10) + "				set @nTotSub = @nTotSub + @nTamSub"
cSQL += Chr(10) + "				set @cmd = 'SELECT @nCount = (ISNULL(COUNT(*), 0)) FROM SX2'+@cEmpresa+'0 WHERE X2_CHAVE  = '''+@cAlias+''' AND X2_MODO = ''E'''"
cSQL += Chr(10) + "				exec sp_executesql @cmd,N'@nCount int output',@nCount output"
cSQL += Chr(10) + "	"					
cSQL += Chr(10) + "				if @nCount > 0"
cSQL += Chr(10) + "				Begin"
cSQL += Chr(10) + "					set @cmd = 'SELECT @nTamSub = X2_TAMFIL FROM SX2'+@cEmpresa+'0 WHERE X2_CHAVE  = '''+@cAlias+''''"
cSQL += Chr(10) + "					exec sp_executesql @cmd,N'@nTamSub int output',@nTamSub output"
cSQL += Chr(10) + "	"						
cSQL += Chr(10) + "					set @nTotSub = @nTotSub + @nTamSub"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			end"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "		set @cFil_Ret = SUBSTRING(@cFil_Corrente,1,@nTotSub)"		
cSQL += Chr(10) + "	end"
cSQL += Chr(10) + "end"
ClsSqlApply("PR_INT_XFILIAL",cSQL,PROC)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Procedure pr_ReturnOperation caso ainda nao exista |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " if exists( select name from sysobjects where name = N'pr_ReturnOperation' and type = 'P' )"
cSQL += Chr(10) + " begin"    
cSQL += Chr(10) + " 	drop procedure dbo.pr_ReturnOperation"
cSQL += Chr(10) + " end"
ClsSqlApply("PR_RETURNOPERATION",cSQL,DROP)

cSQL := " create procedure dbo.pr_ReturnOperation"
cSQL += Chr(10) + " (" 
cSQL += Chr(10) + " 	@tblOrigem  sysname			= null, "
cSQL += Chr(10) + " 	@tblDestino sysname			= null, "
cSQL += Chr(10) + " 	@cRegChave  nvarchar(3826)	= null, "
cSQL += Chr(10) + " 	@cCampWhere varchar(100)	= null, "
cSQL += Chr(10) + " 	@cFiltWhere varchar(500)	= ' ', "
cSQL += Chr(10) + " 	@nSX5		bit				= 0, "
cSQL += Chr(10) + " 	@cTabelaSX5 varchar(3)		= ' ',"
cSQL += Chr(10) + " 	@cWhereQry  varchar(100)    = ' ',"
cSQL += Chr(10) + "		@cReplZero  varchar(1)      = '1',"
cSQL += Chr(10) + "		@cOperacao  varchar(1)      = 'D',"
cSQL += Chr(10) + "		@cChaveSeek	varchar(6)		= ' ',"
cSQL += Chr(10) + "		@cChaveAnt	varchar(6)		= ' ',"
cSQL += Chr(10) + "		@cDescrAnt	varchar(60)		= ' '"
cSQL += Chr(10) + "  ) "
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + " as "
cSQL += Chr(10) + " /* ___________________________________________________________________________________________ "
cSQL += Chr(10) + " //| objeto:      | pr_ReturnOperation	- procedure					  | "
cSQL += Chr(10) + " //  Data criação:| 29/07/2008 "
cSQL += Chr(10) + " //  hora criação:| 07:00	 "
cSQL += Chr(10) + " //  autor:		 | denis dias de almeida "
cSQL += Chr(10) + " //  int:		 | microsiga protheus - integração "
cSQL += Chr(10) + " //  objetivo:	 | validações referentes a registros encontrados no Protheus que não devem "
cSQL += Chr(10) + " 				 | erros que os mesmos retornem  "
cSQL += Chr(10) + " //				 | I - Insert U - Update D - Delete "
cSQL += Chr(10) + " //|___________________________________________________________________________________________| "
cSQL += Chr(10) + " */ "
cSQL += Chr(10) + " Begin "
cSQL += Chr(10) + " 	set nocount on "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " 	declare @cmd		nvarchar(3826) "
cSQL += Chr(10) + " 	declare @cwhere		varchar(3826) "
cSQL += Chr(10) + " 	declare @contador   nvarchar(4) "
cSQL += Chr(10) + " 	declare @nameBD		sysname "
cSQL += Chr(10) + " 	declare @user		varchar(10) "
cSQL += Chr(10) + " 	declare @dtproc		varchar(10) "
cSQL += Chr(10) + " 	declare @hrproc		varchar(10) "
cSQL += Chr(10) + " 	declare @objname	sysname "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " 	set @cwhere		= '' "
cSQL += Chr(10) + " 	set @contador	= 0	 "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " 	if( @tblOrigem is not null and @tblDestino is not null )"
cSQL += Chr(10) + " 		begin"
cSQL += Chr(10) + " 			if(@cRegChave is not null and @cCampWhere is not null)"
cSQL += Chr(10) + " 			begin"
cSQL += Chr(10) + " 				if @cWhereQry != ' '"
cSQL += Chr(10) + " 					begin"
cSQL += Chr(10) + " 						set @cwhere = @cWhereQry"
cSQL += Chr(10) + " 					end"
cSQL += Chr(10) + " 				else"
cSQL += Chr(10) + " 					begin"
cSQL += Chr(10) + " 						set @cwhere = 'where '+@cCampWhere+' in ('+@cRegChave+')'+@cFiltWhere"
cSQL += Chr(10) + " 					end"
cSQL += Chr(10) + " 			end	"
cSQL += Chr(10) + " 			select @nameBD = ltrim(rtrim(INT_ALIAS)) from INT_ALIASBD where INT_SISTEMA = 'RM'"
cSQL += Chr(10) + " "
cSQL += Chr(10) + " 			if( @cwhere is null and @nameBD is not null )"
cSQL += Chr(10) + " 				begin"
cSQL += Chr(10) + " 					set @cmd = 'select @contador = count(*) from " + PxCRetLink() + ".dbo.'+''+@tblDestino+''+' '"
cSQL += Chr(10) + " 					exec sp_executesql @cmd,N'@contador int output',@contador output"
cSQL += Chr(10) + " 					if @contador > 0"
cSQL += Chr(10) + " 						begin"
cSQL += Chr(10) + " 							goto ReturnFailure"
cSQL += Chr(10) + " 						end"
cSQL += Chr(10) + " 				end	"
cSQL += Chr(10) + " 			else"
cSQL += Chr(10) + " 		        begin"
cSQL += Chr(10) + " 					set @cmd = 'select @contador = count(*) from " + PxCRetLink() + ".dbo.'+''+@tblDestino+''+' '+@cwhere"
cSQL += Chr(10) + " 					exec sp_executesql @cmd,N'@contador int output',@contador output"
cSQL += Chr(10) + " 					if @contador > 0"
cSQL += Chr(10) + " 						begin"
cSQL += Chr(10) + " 							goto ReturnFailure"
cSQL += Chr(10) + " 						end	"
cSQL += Chr(10) + " 				end"
cSQL += Chr(10) + " 			"
cSQL += Chr(10) + " 		end"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "ReturnFailure:"
cSQL += Chr(10) + "if @contador > 0"
cSQL += Chr(10) + "	begin	"
cSQL += Chr(10) + "		if @nSX5 <> 0"
cSQL += Chr(10) + "			begin	"
cSQL += Chr(10) + "				if @cReplZero = '1' --Replica com zeros a esquerda"
cSQL += Chr(10) + "					begin"
cSQL += Chr(10) + "						set @cRegChave = replicate('0',len(@cRegChave))+@cRegChave"
cSQL += Chr(10) + "					end"
cSQL += Chr(10) + "				"
cSQL += Chr(10) + "				set @cmd = ' '"
cSQL += Chr(10) + "				--Se a opercao que estiver sendo executada no SX5 for 'D' (delecao), entao volta o registro pra nao deletado"
cSQL += Chr(10) + "				if @cOperacao = 'D'"
cSQL += Chr(10) + "					begin"
cSQL += Chr(10) + "						set @cmd = '(select max(R_E_C_N_O_) from '+@tblOrigem+' where X5_CHAVE = '''+@cRegChave+''' and X5_TABELA = '''+@cTabelaSX5+''' and D_E_L_E_T_= ''*'')'"
cSQL += Chr(10) + "						set @cmd = 'update '+@tblOrigem+' set D_E_L_E_T_ = '' '' where R_E_C_N_O_ = '+@cmd+''"
cSQL += Chr(10) + "					end"
cSQL += Chr(10) + "				--Se a opercao que estiver sendo executada no SX5 for 'U' (alteracao), entao volta o registro com a chave e descricao anterior que estava"
cSQL += Chr(10) + "				else if @cOperacao = 'U' and @cChaveSeek != ' ' and @cChaveAnt != ' ' and @cDescrAnt != ' '"
cSQL += Chr(10) + "					begin"
cSQL += Chr(10) + "						set @cmd = '(select max(R_E_C_N_O_) from '+@tblOrigem+' where X5_CHAVE = '''+@cChaveSeek+''' and X5_TABELA = '''+@cTabelaSX5+''' and D_E_L_E_T_= '' '')'"
cSQL += Chr(10) + "						set @cmd = 'update '+@tblOrigem+' set X5_CHAVE = '''+@cChaveAnt+''', X5_DESCRI = '''+@cDescrAnt+''' where R_E_C_N_O_ = '+@cmd+''"
cSQL += Chr(10) + "					end"
cSQL += Chr(10) + "				"
cSQL += Chr(10) + "				exec sp_executesql @cmd"
cSQL += Chr(10) + "			end	"
cSQL += Chr(10) + "		set @user		= 'PROTHEUS' "
cSQL += Chr(10) + "		set @dtproc		= Convert(varchar(10), getdate(), 103) "
cSQL += Chr(10) + "		set @hrproc		= Convert(varchar(8), getdate(), 108) "
cSQL += Chr(10) + "		if @cOperacao =	'U'"
cSQL += Chr(10) + "			begin"
cSQL += Chr(10) + "				select @objname = 'Não será possível a alteração do registro pois existem relacionamentos entre as tabelas de Destino(['+@tblDestino+'])'"
cSQL += Chr(10) + "			end"
cSQL += Chr(10) + "		else"
cSQL += Chr(10) + "			begin"
cSQL += Chr(10) + "				select @objname = 'Não será possível a exclusão do registro pois existem relacionamentos entre as tabelas de Destino(['+@tblDestino+'])'"
cSQL += Chr(10) + "			end"
cSQL += Chr(10) + "		--Gravação de Log independente "
cSQL += Chr(10) + "		execute dbo.pr_gr_logtbl @user,@dtproc,@hrproc,5111,'U',0,@objname,@cmd	"
cSQL += Chr(10) + "	end "
cSQL += Chr(10) + " End "
ClsSqlApply("PR_RETURNOPERATION",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao que efetua a comparação de Recno ao efetuar  ³
//³Inclusoes no sistema Protheus. Chamada recursiva até³
//³encontrar um recno disponivel.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " if exists( select name from sysobjects where name = N'pr_TopConnVerif' and type = 'P' ) "
cSQL += Chr(10) + " begin  "
cSQL += Chr(10) + " 	drop procedure dbo.pr_TopConnVerif "
cSQL += Chr(10) + " end "
ClsSqlApply("PR_TOPCONNVERIF",cSQL,DROP)

cSQL := " create procedure dbo.pr_TopConnVerif "
cSQL += Chr(10) + " (  "
cSQL += Chr(10) + "   @nRecnoOld nvarchar(20) output, "
cSQL += Chr(10) + "   @tab nvarchar(15)	 "
cSQL += Chr(10) + "  ) "
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + " as "
cSQL += Chr(10) + " /* ___________________________________________________________________________________________ "
cSQL += Chr(10) + " //| objeto:      | pr_TopConnVerif	- procedure												  | "									
cSQL += Chr(10) + " //  data criação:| 12/05/2008	 "
cSQL += Chr(10) + " //  hora criação:| 07:00 "
cSQL += Chr(10) + " //  autor:		 | denis dias de almeida	 "
cSQL += Chr(10) + " //  int:		 | microsiga protheus - integração "
cSQL += Chr(10) + " //  objetivo:	 | verifica se registro pode ou não ser incluído no campo recno "
cSQL += Chr(10) + " 				 | das tabelas do protheus "
cSQL += Chr(10) + " //|___________________________________________________________________________________________| "
cSQL += Chr(10) + " */   "
cSQL += Chr(10) + " Begin "
cSQL += Chr(10) + " 	set nocount on;	 "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " 	create table #tblsomexist( col_tot nvarchar(20) not null,col_id int not null identity ) "
cSQL += Chr(10) + " 	create table #tblreturn( col_recno nvarchar(20) not null,col_id int not null identity ) "
cSQL += Chr(10) + "  "
cSQL += Chr(10) + " 	declare @rec		nvarchar(20) "
cSQL += Chr(10) + " 	declare @cmd		nvarchar(1000) "
cSQL += Chr(10) + " 	declare @recnoret   nvarchar(20) "
cSQL += Chr(10) + " 	declare @rowcount   int	 "
cSQL += Chr(10) + "  "
cSQL += Chr(10) + " 	set @rowcount = 0 "
cSQL += Chr(10) + " 	select @cmd = 'insert into #tblsomexist(col_tot) select count(*) from '+''+@tab+''+' where R_E_C_N_O_ = '+''+@nRecnoOld+' '	"
cSQL += Chr(10) + " 	exec(@cmd) "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " 	select @rowcount = max(col_tot) from #tblsomexist "
cSQL += Chr(10) + " 	if( @rowcount > 0 ) "
cSQL += Chr(10) + " 		begin "
cSQL += Chr(10) + " 			select @cmd = 'insert into #tblreturn(col_recno) select isnull(max(R_E_C_N_O_)+1,1) from '+''+@tab+' ' "
cSQL += Chr(10) + " 			exec(@cmd) "
cSQL += Chr(10) + " 			select @recnoret = isnull(max(col_recno),1) from #tblreturn "			
cSQL += Chr(10) + " 			exec dbo.pr_TopConnVerif @recnoret output,@tab "
cSQL += Chr(10) + " 			set @nRecnoOld = @recnoret "
cSQL += Chr(10) + " 		end "
cSQL += Chr(10) + " 	else "
cSQL += Chr(10) + " 		begin "
cSQL += Chr(10) + " 			set @nRecnoOld = @nRecnoOld "									 
cSQL += Chr(10) + " 		end "
cSQL += Chr(10) + " 	drop table dbo.#tblreturn "
cSQL += Chr(10) + " 	drop table dbo.#tblsomexist "
cSQL += Chr(10) + " End "
ClsSqlApply("PR_TOPCONNVERIF",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure para tratamento específico de erros - SQL Server³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " if exists( select name from sysobjects where name = N'pr_gr_logtbl' and type = 'P' ) "
cSQL += Chr(10) + " begin  "
cSQL += Chr(10) + " 	drop procedure dbo.pr_gr_logtbl "
cSQL += Chr(10) + " end "
ClsSqlApply("PR_GR_LOGTBL",cSQL,DROP)

cSQL := " create procedure dbo.pr_gr_logtbl "
cSQL += Chr(10) + " (  "
cSQL += Chr(10) + "  @usuario		varchar(50) = '', "
cSQL += Chr(10) + "  @datainc		varchar(10),	 "
cSQL += Chr(10) + "  @hora			varchar(10), 	  "
cSQL += Chr(10) + "  @error			int, "
cSQL += Chr(10) + "  @typeoper		varchar(1), "
cSQL += Chr(10) + "  @idrotina		nvarchar(15)   = 0 output, "
cSQL += Chr(10) + "  @objname		nvarchar(3826) = '', "
cSQL += Chr(10) + "  @comandsql		varchar(3826)  = '' 	 "
cSQL += Chr(10) + " )  "
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + " as "
cSQL += Chr(10) + " /* ___________________________________________________________________________________________ "
cSQL += Chr(10) + " //| objeto:      | pr_gr_logtbl	- procedure													  |	 "								
cSQL += Chr(10) + " //  data criação:| 06/05/2008	 "
cSQL += Chr(10) + " //  hora criação:| 07:00 "
cSQL += Chr(10) + " //  autor:		 | denis dias de almeida	 "
cSQL += Chr(10) + " //  int:		 | microsiga protheus - integração "
cSQL += Chr(10) + " //  objetivo:	 | criação de tabela genérica de logs conforme transações de procedures "
cSQL += Chr(10) + " 				 | triggers e functions - sempre adicionar antes da cláusula rollback "
cSQL += Chr(10) + " //|___________________________________________________________________________________________| "
cSQL += Chr(10) + "  */   "
cSQL += Chr(10) + "  Begin "
cSQL += Chr(10) + "  	set nocount on;	 "
cSQL += Chr(10) + "  	 "
cSQL += Chr(10) + "  	if( @objname is null or @objname = ' ' ) "
cSQL += Chr(10) + "  	begin "
cSQL += Chr(10) + "  		select @objname = Object_Name(@@procid) "
cSQL += Chr(10) + "  	end	  "
cSQL += Chr(10) + "  	 "
cSQL += Chr(10) + "  	if not exists(select * from sysobjects where xtype = 'U' and name  = 'LOG_TRANSACTION')  "
cSQL += Chr(10) + "  	begin "
cSQL += Chr(10) + "  	  create table dbo.LOG_TRANSACTION "
cSQL += Chr(10) + "  		( "
cSQL += Chr(10) + "  		   COL_ID		 NUMERIC(18, 0) NOT NULL IDENTITY(1,1), "
cSQL += Chr(10) + "  		   COL_USER		 VARCHAR(50) NOT NULL, "
cSQL += Chr(10) + "  		   COL_DATA		 VARCHAR(10) NOT NULL,	 "
cSQL += Chr(10) + "  		   COL_HORA		 VARCHAR(8) NOT NULL, "
cSQL += Chr(10) + "  		   COL_PROCESS	 VARCHAR(800) NOT NULL, "
cSQL += Chr(10) + "  		   COL_ROTINA    VARCHAR(20) NOT NULL,	 "
cSQL += Chr(10) + "  		   COL_PRODUTO   VARCHAR(60) NOT NULL, "
cSQL += Chr(10) + "  		   COL_HOSTNAME  VARCHAR(60) NOT NULL, "
cSQL += Chr(10) + "  		   COL_RAISERROR INT NOT NULL, "
cSQL += Chr(10) + "  		   COL_TYPEOPER  VARCHAR(1), "
cSQL += Chr(10) + "  		   COL_IDROTINAP NVARCHAR(15), "
cSQL += Chr(10) + "  		   COL_COMANDSQL VARCHAR(3826)	 "
cSQL += Chr(10) + "  		) 	     "
cSQL += Chr(10) + "  	end	 "
cSQL += Chr(10) + "   "
cSQL += Chr(10) + "     declare @hostname		varchar(20) "
cSQL += Chr(10) + "  	declare @loginame		varchar(20) "
cSQL += Chr(10) + "  	declare @progname		varchar(60) "
cSQL += Chr(10) + "  	declare @database_name  varchar(20) "
cSQL += Chr(10) + "  	declare @error2			int  "
cSQL += Chr(10) + "  	declare @rowcount		int "
cSQL += Chr(10) + "  	 "
cSQL += Chr(10) + "  	begin tran			 "
cSQL += Chr(10) + "   "
cSQL += Chr(10) + "	    if @usuario = ' ' or @usuario is null"
cSQL += Chr(10) + "		    begin"
cSQL += Chr(10) + "  			select @hostname=hostname,@loginame=loginame,@progname=program_name"
cSQL += Chr(10) + "  			  from master.dbo.sysprocesses --(NoLock)"
cSQL += Chr(10) + "  			 where spid = @@spid"
cSQL += Chr(10) + "		    end"
cSQL += Chr(10) + "	    else"
cSQL += Chr(10) + "			set @loginame = @usuario"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "		    begin"
cSQL += Chr(10) + "  			select @hostname=hostname,@progname=program_name"
cSQL += Chr(10) + "  			  from master.dbo.sysprocesses --(NoLock)"
cSQL += Chr(10) + "  			 where spid = @@spid"
cSQL += Chr(10) + "		    end"
cSQL += Chr(10) + "  	 "
cSQL += Chr(10) + "  	if exists(select * from sysobjects where xtype = 'U' and name  = 'LOG_TRANSACTION')  "
cSQL += Chr(10) + "  		begin			  		  	 			 "
cSQL += Chr(10) + "  		  insert into dbo.LOG_TRANSACTION "
cSQL += Chr(10) + "  			(COL_USER,COL_DATA,COL_HORA,COL_PROCESS,COL_ROTINA,COL_PRODUTO,COL_HOSTNAME,COL_RAISERROR,COL_TYPEOPER,COL_IDROTINAP,COL_COMANDSQL) "
cSQL += Chr(10) + "  			values (''+@loginame+'',''+@datainc+'',''+@hora+'',''+@objname+'','PROTHE','PROTHE',''+@hostname+'',@error,@typeoper,@idrotina,@comandsql)	"
cSQL += Chr(10) + "  			--a transação é confirmada "
cSQL += Chr(10) + "  			select @error2 = @@error "
cSQL += Chr(10) + "  			if @error2 = 0	 "
cSQL += Chr(10) + "  			begin			 "		
cSQL += Chr(10) + "  				commit tran "
cSQL += Chr(10) + "  			end	 "
cSQL += Chr(10) + "  		end "
cSQL += Chr(10) + "  	else "
cSQL += Chr(10) + "  		begin "
cSQL += Chr(10) + "  			--não existindo a base de dados o erro é apresentado "
cSQL += Chr(10) + "  			if @@trancount > 0	 "
cSQL += Chr(10) + "  				begin			 "
cSQL += Chr(10) + "  					rollback tran "
cSQL += Chr(10) + "  					select @database_name = db_name() "
cSQL += Chr(10) + "  					raiserror('Tabela não existente no database',15,1,@database_name) "
cSQL += Chr(10) + "  					return(1)--nos casos e não sucesso na transação "
cSQL += Chr(10) + "  				end "
cSQL += Chr(10) + "  		end "
cSQL += Chr(10) + "  End  "
cSQL += Chr(10) + "  return(0) "
ClsSqlApply("PR_GR_LOGTBL",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure para burlar problema de gravação de log em ³
//³Triggers no sql 2000. Sem execução de Try Catch que  ³
//³só é existente na versão 2005.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " if exists( select name from sysobjects where name = N'pr_InsertLogTransaction' and type = 'P' ) "
cSQL += Chr(10) + " begin  "
cSQL += Chr(10) + " 	drop procedure dbo.pr_InsertLogTransaction "
cSQL += Chr(10) + " end "
ClsSqlApply("PR_INSERTLOGTRANSACTION",cSQL,DROP)

cSQL := " create procedure dbo.pr_InsertLogTransaction "
cSQL += Chr(10) + " (  "
cSQL += Chr(10) + " 	@cmd		varchar(3826) = '', "
cSQL += Chr(10) + " 	@user		nvarchar(25), "
cSQL += Chr(10) + " 	@dtproc		varchar(10), "
cSQL += Chr(10) + " 	@hrproc		varchar(8), "
cSQL += Chr(10) + " 	@objname	nvarchar(300), "
cSQL += Chr(10) + " 	@error		int			  = 0, "
cSQL += Chr(10) + " 	@cId		nvarchar(10)  = 0, "
cSQL += Chr(10) + " 	@ctype		nvarchar(1)	  = 'I', " 
cSQL += Chr(10) + " 	@nindtran   int			  = 0 "
cSQL += Chr(10) + "  )  "
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + " as "
cSQL += Chr(10) + " /* ___________________________________________________________________________________________ "
cSQL += Chr(10) + " //| objeto:      | pr_InsertLogTransaction	- procedure										  | "
cSQL += Chr(10) + " //  Data criação:| 11/06/2008	 "
cSQL += Chr(10) + " //  hora criação:| 07:00 "
cSQL += Chr(10) + " //  autor:		 | denis dias de almeida	 "
cSQL += Chr(10) + " //  int:		 | microsiga protheus - integração "
cSQL += Chr(10) + " //  objetivo:	 | efetua exclusao e insercao de comandos a serem executados independente de  "
cSQL += Chr(10) + " 				 | erros que os mesmos retornem  "
cSQL += Chr(10) + " //				 | I - Insert U - Update D - Delete			 "
cSQL += Chr(10) + " //|___________________________________________________________________________________________| "
cSQL += Chr(10) + " */ "
cSQL += Chr(10) + " Begin "
cSQL += Chr(10) + " 	set nocount on "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " 	declare @cmd2   nvarchar(3826) "
cSQL += Chr(10) + " 	declare @err    int	"		 
cSQL += Chr(10) + " "
cSQL += Chr(10) + " 	if( @ctype = 'I' ) "
cSQL += Chr(10) + " 		begin "			
cSQL += Chr(10) + " 			execute dbo.pr_gr_logtbl @user,@dtproc,@hrproc,@error,'I',@cId,@objname,@cmd "
cSQL += Chr(10) + " 			select @err = @@error "
cSQL += Chr(10) + " 		end	 "
cSQL += Chr(10) + " 	else if( @ctype = 'D' )	"
cSQL += Chr(10) + " 		begin "
cSQL += Chr(10) + " 			if( @nindtran is not null ) "
cSQL += Chr(10) + " 				begin "
cSQL += Chr(10) + " 					set @cmd2 = 'delete from dbo.LOG_TRANSACTION where COL_USER = '''+@user+''' and COL_DATA = '''+@dtproc+''' and COL_HORA = '''+@hrproc+''' ' "
cSQL += Chr(10) + " 					exec sp_executesql @cmd2 "	
cSQL += Chr(10) + " 				end "
cSQL += Chr(10) + " 		end "
cSQL += Chr(10) + " 	else "
cSQL += Chr(10) + " 		begin "
cSQL += Chr(10) + " 			if( @nindtran is not null ) "
cSQL += Chr(10) + " 				begin "
cSQL += Chr(10) + " 					set @cmd2 = 'update dbo.LOG_TRANSACTION set COL_RAISERROR='+''+convert(varchar(5),@error)+''+' where COL_USER = '''+@user+''' and COL_DATA = '''+@dtproc+''' and COL_HORA = '''+@hrproc+''' ' "
cSQL += Chr(10) + " 					exec sp_executesql @cmd2 "
cSQL += Chr(10) + " 				end "
cSQL += Chr(10) + " 		end "
cSQL += Chr(10) + " "	
cSQL += Chr(10) + " End "
ClsSqlApply("PR_INSERTLOGTRANSACTION",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_GrvXML 			                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "	if exists (select name from sysobjects where name = N'pr_GrvXML' and type = 'P') "
cSQL += Chr(10) + "	begin     "
cSQL += Chr(10) + "		drop procedure dbo.pr_GrvXML"
cSQL += Chr(10) + "	end "
ClsSqlApply("PR_GRVXML",cSQL,DROP)

cSQL := ""
cSQL += Chr(10) + "/* __________________________________________________________________________________________________ "
cSQL += Chr(10) + " //| objeto:      | pr_GrvXML                                                                      	|"
cSQL += Chr(10) + " //| Tipo:        | Procedure                                                                       	|"
cSQL += Chr(10) + " //| Since        | 12/07/2011                                                                      	|"
cSQL += Chr(10) + " //| Time         | 04:27 AM                                                                        	|" 
cSQL += Chr(10) + " //| Author:      | Cesar Bianchi                                                                   	|"
cSQL += Chr(10) + " //| Use:		  | Microsiga Protheus (Integracao Protheus x TOTVS Educacional)                    |"
cSQL += Chr(10) + " //| Subject:	  | Realiza a inclusao de um novo registro a partir dos dados (Campos + conteudos   |"
cSQL += Chr(10) + " //| 			  | passados como parametro)                                                        | "
cSQL += Chr(10) + " //| 																								| "
cSQL += Chr(10) + " //|				³LAYOUT DO XML SEMPRE DEVE SEGUIR MODELO ABAIXO										| "
cSQL += Chr(10) + " //|																									| "
cSQL += Chr(10) + " //|					<Table>																			|"
cSQL += Chr(10) + " //|						<Fields>																	| "
cSQL += Chr(10) + " //|							<FieldName>E1_VALOR</FieldName>											| "
cSQL += Chr(10) + " //|							<TypeVar>N</TypeVar>													| "
cSQL += Chr(10) + " //|							<Content>150.36</Content>												| "
cSQL += Chr(10) + " //|						</Fields>																	| "
cSQL += Chr(10) + " //|						<Fields>																	| "
cSQL += Chr(10) + " //|							<FieldName>E1_NOMCLI</FieldName>										| "
cSQL += Chr(10) + " //|							<TypeVar>C</TypeVar>													| "
cSQL += Chr(10) + " //|							<Content>Tia Silvana</Content>											| "
cSQL += Chr(10) + " //|						</Fields>																	| "
cSQL += Chr(10) + " //|					 </Table>																		| "
cSQL += Chr(10) + " //|________________________________________________________________________________________________	| "
cSQL += Chr(10) + " */   " 
cSQL += Chr(10) + " "
cSQL += Chr(10) + "CREATE PROCEDURE [dbo].[pr_GrvXML] "
cSQL += Chr(10) + " (  "
cSQL += Chr(10) + " 	@cTable VARCHAR(6),     --Alias + Empresa"
cSQL += Chr(10) + " 	@cType  VARCHAR(1),     --T = Inclusao, F = Alteracao"
cSQL += Chr(10) + " 	@oDadosXML XML			--Dados do insert em formato XML"
cSQL += Chr(10) + " )"
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif  
cSQL += Chr(10) + " AS"
cSQL += Chr(10) + " "
cSQL += Chr(10) + " BEGIN  "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	DECLARE @nI			INTEGER"
cSQL += Chr(10) + "	DECLARE @nJ			INTEGER"
cSQL += Chr(10) + "	DECLARE @cQuery		NVARCHAR(4000)"
cSQL += Chr(10) + "	DECLARE @cAux		NVARCHAR(4000)"
cSQL += Chr(10) + "	DECLARE @cFieldName VARCHAR(20)"
cSQL += Chr(10) + "	DECLARE @cContent	VARCHAR(255)"
cSQL += Chr(10) + "	DECLARE @cFieldType VARCHAR(5)"
cSQL += Chr(10) + "	DECLARE @nRecno		INTEGER"
cSQL += Chr(10) + "	DECLARE @error		NVARCHAR"
cSQL += Chr(10) + "	 "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "    /*1º Verifica se a tabela existe no banco de dados do protheus*/"
cSQL += Chr(10) + "    IF (SELECT COUNT(name) FROM sys.sysobjects WHERE name = @cTable) > 0"
cSQL += Chr(10) + "        BEGIN"
cSQL += Chr(10) + ""
cSQL += Chr(10) + "			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "			/*³Cria a Temporary Table*/"
cSQL += Chr(10) + "			/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "			IF object_id('tempdb..#tb_tempXML') is not null"
cSQL += Chr(10) + "				DROP TABLE #tb_tempXML"
cSQL += Chr(10) + "			CREATE TABLE #tb_tempXML (FIELDNAME VarChar(20),TYPEFIELD VarChar(20), CONTENT VarChar(255))"
cSQL += Chr(10) + "           	"
cSQL += Chr(10) + "			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "			/*³Pega o XML e joga na Temporary Table*/"
cSQL += Chr(10) + "			/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "			INSERT #tb_tempXML SELECT 
cSQL += Chr(10) + "				tab.col.value('FieldName[1]','VARCHAR(20)') AS FIELDNAME,"
cSQL += Chr(10) + "				tab.col.value('TypeVar[1]','VARCHAR(20)') AS TYPEFIELD,"
cSQL += Chr(10) + "				tab.col.value('Content[1]','VARCHAR(255)') AS CONTENT"
cSQL += Chr(10) + "				FROM @oDadosXML.nodes('/Table/Fields') tab(col)"  
cSQL += Chr(10) + ""
cSQL += Chr(10) + "			--ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿"
cSQL += Chr(10) + "			--³Preenche com espacos em branco no final da variavel OU	--³"
cSQL += Chr(10) + "			--³ Truca o conteudo (se for maior que o limite do campo)	--³"
cSQL += Chr(10) + "			--³ Também Remove apostrofos								--³"
cSQL += Chr(10) + "			--³ Para isso, monta um CURSOR								--³"
cSQL += Chr(10) + "			--ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ"
cSQL += Chr(10) + "			DECLARE CurFields CURSOR FOR SELECT FIELDNAME, CONTENT, TYPEFIELD FROM #tb_tempXML					--Consulta do cursor"
cSQL += Chr(10) + "			OPEN CurFields																						--Abre Cursor"
cSQL += Chr(10) + "			FETCH NEXT FROM CurFields INTO @cFieldName, @cContent, @cFieldType									--Posiciona Cursor"
cSQL += Chr(10) + "			WHILE (@@FETCH_STATUS = 0)																			--Laco do Cursor	"
cSQL += Chr(10) + "				BEGIN"
cSQL += Chr(10) + "					If (rtrim(ltrim(@cFieldType)) = 'C')     "
cSQL += Chr(10) + "                        BEGIN"
cSQL += Chr(10) + "                            --Verifica se existe apostrofo e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "                            EXEC dbo.pr_INT_Aspas @cContent OUTPUT"
cSQL += Chr(10) + "                            "
cSQL += Chr(10) + "                            --Adiciona espacos em branco ao final (ou trunca) se necessario  "
cSQL += Chr(10) + "                            SET @cAux = (select dbo.padr(@cFieldName, @cContent, NULL, @cTable))"
cSQL += Chr(10) + ""
cSQL += Chr(10) + "                            --Atualiza a pivot_table com o conteudo sucedido de espacos e sem apostofros"
cSQL += Chr(10) + "                            UPDATE #tb_tempXML SET CONTENT = @cAux WHERE FIELDNAME = @cFieldName"
cSQL += Chr(10) + "                        END "
cSQL += Chr(10) + "                    FETCH NEXT FROM CurFields INTO @cFieldName, @cContent, @cFieldType							--Proxima Linha Cursor"
cSQL += Chr(10) + "				END																								--Final de Laco"
cSQL += Chr(10) + "			CLOSE CurFields																						--Fecha Cursor"
cSQL += Chr(10) + "			DEALLOCATE CurFields																				--Desaloca Cursor"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			--ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿"
cSQL += Chr(10) + "			--³Busca o proximo recno disponivel							--³"
cSQL += Chr(10) + "			--ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ"
cSQL += Chr(10) + "			SET @cQuery = 'select isnull(max(R_E_C_N_O_), 0) from ' + @cTable"
cSQL += Chr(10) + "			IF object_id('tempdb..#tb_tempCR1') is not null"
cSQL += Chr(10) + "				BEGIN"
cSQL += Chr(10) + "					DROP TABLE #tb_tempCR1"
cSQL += Chr(10) + "				END"
cSQL += Chr(10) + "			CREATE TABLE #tb_tempCR1 (qtd nvarchar(20))"
cSQL += Chr(10) + "			INSERT #tb_tempCR1 EXECUTE(@cQuery)"
cSQL += Chr(10) + "			SET @nRecno = (SELECT qtd FROM #tb_tempCR1)"
cSQL += Chr(10) + "			SET @nRecno = @nRecno+1"
cSQL += Chr(10) + "			exec dbo.pr_TopConnVerif @nRecno output, @cTable"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			 "
cSQL += Chr(10) + "			--ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿"
cSQL += Chr(10) + "			--³Monta uma SuperString com a query de insert da tabela	--³"
cSQL += Chr(10) + "			--³que vai ganhar o novo registro                        	--³"
cSQL += Chr(10) + "			--³ Para isso, monta um DOIS CURSORES.						--³"
cSQL += Chr(10) + "			--³ 1 - Estabelece os campos do Insert						--³"
cSQL += Chr(10) + "			--³ 2 - Estabelece os dados do Insert						--³"
cSQL += Chr(10) + "			--ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ"
cSQL += Chr(10) + "			--Cursor I"
cSQL += Chr(10) + "			SET @cQuery = 'INSERT INTO dbo.' + @cTable + ' ('            "
cSQL += Chr(10) + "			SET @nI = 0"
cSQL += Chr(10) + "			DECLARE CurFields CURSOR FOR SELECT FIELDNAME FROM #tb_tempXML							--Consulta do cursor"
cSQL += Chr(10) + "			OPEN CurFields																			--Abre Cursor"
cSQL += Chr(10) + "			FETCH NEXT FROM CurFields INTO @cFieldName												--Posiciona Cursor	"
cSQL += Chr(10) + "			WHILE @@FETCH_STATUS = 0																--Laco do Cursor	"
cSQL += Chr(10) + "				BEGIN"
cSQL += Chr(10) + "					SET @nI = @nI + 1"
cSQL += Chr(10) + "					SET @cQuery = @cQuery + rtrim(ltrim(@cFieldName)) "
cSQL += Chr(10) + "					SET @cQuery = @cQuery + ','"
cSQL += Chr(10) + "					FETCH NEXT FROM CurFields INTO @cFieldName"
cSQL += Chr(10) + "				END"
cSQL += Chr(10) + "			CLOSE CurFields																			--Fecha Cursor"
cSQL += Chr(10) + "			DEALLOCATE CurFields																	--Desaloca Cursor"
cSQL += Chr(10) + "			SET @cQuery = @cQuery + 'R_E_C_N_O_'"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			--Cursor II"
cSQL += Chr(10) + "			SET @cQuery = @cQuery + ') VALUES ('            "
cSQL += Chr(10) + "			SET @nI = 0"
cSQL += Chr(10) + "			DECLARE CurFields CURSOR FOR SELECT CONTENT, TYPEFIELD FROM #tb_tempXML					--Consulta do cursor"
cSQL += Chr(10) + "			OPEN CurFields"
cSQL += Chr(10) + "			FETCH NEXT FROM CurFields INTO @cContent, @cFieldType									--Posiciona no First Recno	"
cSQL += Chr(10) + "			WHILE @@FETCH_STATUS = 0																--Laco do Cursor	"
cSQL += Chr(10) + "				BEGIN"
cSQL += Chr(10) + "					SET @nI = @nI + 1"
cSQL += Chr(10) + "					IF (rtrim(ltrim(@cFieldType)) = 'C')"
cSQL += Chr(10) + "						--Se tipo eh caractere, entao abre aspas simples"
cSQL += Chr(10) + "						BEGIN"
cSQL += Chr(10) + "							SET @cQuery = @cQuery + ''''"
cSQL += Chr(10) + "						END"
cSQL += Chr(10) + "					SET @cQuery = @cQuery + @cContent "
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					IF (rtrim(ltrim(@cFieldType)) = 'C')"
cSQL += Chr(10) + "						--Se tipo eh caractere, entao abre aspas simples"
cSQL += Chr(10) + "						BEGIN"
cSQL += Chr(10) + "							SET @cQuery = @cQuery + ''''"
cSQL += Chr(10) + "						END"
cSQL += Chr(10) + "					SET @cQuery = @cQuery + ','"
cSQL += Chr(10) + "					FETCH NEXT FROM CurFields INTO @cContent, @cFieldType"
cSQL += Chr(10) + "				END"
cSQL += Chr(10) + "			SET @cQuery = @cQuery + convert(varchar,@nRecno) + ')'	"
cSQL += Chr(10) + "			CLOSE CurFields																			--Fecha Cursor"
cSQL += Chr(10) + "			DEALLOCATE CurFields																	--Desaloca Cursor"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			--ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿"
cSQL += Chr(10) + "			--³Executa a Query de INSERT								--³"
cSQL += Chr(10) + "			--³(Burn, burn, yes ya gonna burn!!)						--³"
cSQL += Chr(10) + "			--ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ"
cSQL += Chr(10) + "			BEGIN TRANSACTION"
cSQL += Chr(10) + "			SET @cQuery = dbo.success(@cQuery)"
cSQL += Chr(10) + "			EXEC dbo.pr_IsLogDebug '### QUERY DE INSERT INICIO ### '"
cSQL += Chr(10) + "			EXEC dbo.pr_IsLogDebug @cQuery"
cSQL += Chr(10) + "			EXEC dbo.pr_IsLogDebug '### QUERY DE INSERT FINAL ### '"
cSQL += Chr(10) + "				"
cSQL += Chr(10) + "			EXEC(@cQuery)"
cSQL += Chr(10) + "			SELECT @error = @@error "
cSQL += Chr(10) + "			IF(@error = 0 )"
cSQL += Chr(10) + "				COMMIT TRANSACTION"
cSQL += Chr(10) + "			Else"
cSQL += Chr(10) + "				ROLLBACK TRANSACTION"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "			--ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿"
cSQL += Chr(10) + "			--³Dropa as pivot_tables e a muambada toda					--³"
cSQL += Chr(10) + "			--ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					"
cSQL += Chr(10) + "			IF object_id('tempdb..#tb_tempCR1') is not null"
cSQL += Chr(10) + "				BEGIN"
cSQL += Chr(10) + "					DROP TABLE #tb_tempCR1"
cSQL += Chr(10) + "				END"
cSQL += Chr(10) + "			IF object_id('tempdb..#tb_tempXML') is not null"
cSQL += Chr(10) + "				BEGIN"
cSQL += Chr(10) + "					DROP TABLE #tb_tempXML"
cSQL += Chr(10) + "				END"
cSQL += Chr(10) + "        END       "
cSQL += Chr(10) + "    ELSE       "
cSQL += Chr(10) + "			/*CONTROLE DEBUG-LOG*/"
cSQL += Chr(10) + "			EXEC dbo.pr_IsLogDebug 'pr_GrvXML WARNING: TABLE DONT EXISTS IN THE DATABASE !!!'"
cSQL += Chr(10) + "END"
ClsSqlApply("PR_GRVXML",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_AddNode               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "	if exists (select name from sysobjects where name = N'pr_AddNode' and type = 'P') "
cSQL += Chr(10) + "	begin     "
cSQL += Chr(10) + "		drop procedure dbo.pr_AddNode"
cSQL += Chr(10) + "	end "
ClsSqlApply("PR_ADDNODE",cSQL,DROP)

cSQL := ""
cSQL += Chr(10) + "	/* __________________________________________________________________________________________________ "
cSQL += Chr(10) + "	 //| objeto:      | pr_AddNode																		|"
cSQL += Chr(10) + "	 //| Tipo:        | Procedure                                                                       |"
cSQL += Chr(10) + "	 //| Since        | 18/07/2011                                                                      |"
cSQL += Chr(10) + "	 //| Time         | 11:18 AM                                                                        |"
cSQL += Chr(10) + "	 //| Author:      | Cesar Bianchi                                                                   |"
cSQL += Chr(10) + "	 //| Use:		  | Microsiga Protheus (Integracao Protheus x TOTVS Educacional)                    |"
cSQL += Chr(10) + "	 //| Subject:	  | Monta um nó em String a partir dos itens passados como parametro			    |"
cSQL += Chr(10) + "	 //| 																								|" 
cSQL += Chr(10) + "	 //|				³LAYOUT DO XML SEMPRE DEVE SEGUIR MODELO ABAIXO									|"
cSQL += Chr(10) + "	 //|																								|" 
cSQL += Chr(10) + "	 //|					<Table>																		|"
cSQL += Chr(10) + "	 //|						<Fields>																|" 
cSQL += Chr(10) + "	 //|							<FieldName>E1_VALOR</FieldName>										|" 
cSQL += Chr(10) + "	 //|							<TypeVar>N</TypeVar>												|" 
cSQL += Chr(10) + "	 //|							<Content>150.36</Content>											|" 
cSQL += Chr(10) + "	 //|						</Fields>																|" 
cSQL += Chr(10) + "	 //|						<Fields>																|" 
cSQL += Chr(10) + "	 //|							<FieldName>E1_NOMCLI</FieldName>									|" 
cSQL += Chr(10) + "	 //|							<TypeVar>C</TypeVar>												|" 
cSQL += Chr(10) + "	 //|							<Content>Tia Silvana</Content>										|" 
cSQL += Chr(10) + "	 //|						</Fields>																|" 
cSQL += Chr(10) + "	 //|					 </Table>																	|" 
cSQL += Chr(10) + "	 //|________________________________________________________________________________________________|" 
cSQL += Chr(10) + "	 */  " 
cSQL += Chr(10) + "	 "
cSQL += Chr(10) + "CREATE PROCEDURE [dbo].[pr_AddNode] "
cSQL += Chr(10) + " (  "
cSQL += Chr(10) + " 	@cFieldName VARCHAR(20),				--Nome do campo / SubNó = <FieldName>"
cSQL += Chr(10) + " 	@cTypeField VARCHAR(1),					--Tipo do campo / SubNó = <TypeVar>"
cSQL += Chr(10) + " 	@cContent   NVARCHAR(500),				--Conteudo		/ SubNó = <Content>"
cSQL += Chr(10) + " 	@cXML		NVARCHAR(MAX) OUTPUT		--XML (em String) aonde o Nó sera adicionado"
cSQL += Chr(10) + "	 )  "
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	" WITH ENCRYPTION "
endif
cSQL += Chr(10) + "AS"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "BEGIN  "
cSQL += Chr(10) + "	DECLARE @cStringNode NVARCHAR(500)"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	SET @cStringNode = '<Fields>'"
cSQL += Chr(10) + "	SET @cStringNode = + @cStringNode +  '<FieldName>' + @cFieldName + '</FieldName>'"
cSQL += Chr(10) + "	SET @cStringNode = + @cStringNode +  '<TypeVar>' + @cTypeField + '</TypeVar>'"
cSQL += Chr(10) + "	SET @cStringNode = + @cStringNode +  '<Content>' + @cContent + '</Content>'"
cSQL += Chr(10) + "	SET @cStringNode = + @cStringNode +  '</Fields>'"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	 /*Adiciona o Nó no XML recebido como parametro (XML ainda é uma STRING)*/"
cSQL += Chr(10) + "	 SET @cXML = @cXML + @cStringNode	"
cSQL += Chr(10) + "	END"
cSQL += Chr(10) + "	"
ClsSqlApply("PR_ADDNODE",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_IsTaxes               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "	if exists (select name from sysobjects where name = N'pr_IsTaxes' and type = 'P') "
cSQL += Chr(10) + "	begin     "
cSQL += Chr(10) + "		drop procedure dbo.pr_IsTaxes"
cSQL += Chr(10) + "	end "
ClsSqlApply("PR_ISTAXES",cSQL,DROP)

cSQL := ""
cSQL += Chr(10) + "/* __________________________________________________________________________________________________ "
cSQL += Chr(10) + " //| objeto:      | pr_IsTaxes                                                                      	|"
cSQL += Chr(10) + " //| Tipo:        | Procedure                                                                       	|"
cSQL += Chr(10) + " //| Since        | 19/07/2011                                                                      	|"
cSQL += Chr(10) + " //| Time         | 19:53 PM                                                                        	|" 
cSQL += Chr(10) + " //| Author:      | Cesar Bianchi                                                                   	|"
cSQL += Chr(10) + " //| Use:		  | Verifica se determinado titulo incide ou nao impostos, de acordo com a natureza |"
cSQL += Chr(10) + " //| Subject:	  | e cliente informado por parametros. Retorna 2 caso positivo, 0 ou 1 em negativo |"
cSQL += Chr(10) + " //|________________________________________________________________________________________________	|" 
cSQL += Chr(10) + " */   "
cSQL += Chr(10) + "CREATE PROCEDURE [dbo].[pr_IsTaxes] "
cSQL += Chr(10) + " (  "
cSQL += Chr(10) + " 	@cEmpresa   VARCHAR(2),		--Cod Empresa	"
cSQL += Chr(10) + " 	@cED_FILIAL VARCHAR(2),		--Filial utilizada na SED"
cSQL += Chr(10) + " 	@cNatureza	VARCHAR(10),	--Natureza do titulo incluso"
cSQL += Chr(10) + " 	@cCodCli	VARCHAR("+ ClsTamX3("A1_COD") +"),		--Codigo do cliente sacado no titulo"
cSQL += Chr(10) + " 	@cLojCli	VARCHAR(2),		--Loja do cliente sacado no titulo 	"
cSQL += Chr(10) + " 	@cTypeTaxe	VARCHAR(10),	--Campo relativo ao imposto que se deseja consultar obrigatoriedade"
cSQL += Chr(10) + " 	@nTotal		INTEGER OUTPUT,"
cSQL += Chr(10) + " 	@nAliq		FLOAT OUTPUT"
cSQL += Chr(10) + " )  "
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + " AS"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	BEGIN  "
cSQL += Chr(10) + "		DECLARE @cmd		NVARCHAR(MAX)		--Variavel auxiliar para armazenar strings de queries"
cSQL += Chr(10) + "		DECLARE @nQtd		INTEGER				--Variavel auxiliar para armazenar a quantidade de regs encontrados"
cSQL += Chr(10) + "		DECLARE @cTableNat	VARCHAR(6)			--Variavel que armazena o nome fisico da tabela de Naturezas do Protheus"
cSQL += Chr(10) + "		DECLARE @cTableCLI	VARCHAR(6)			--Variavel que armazena o nome fisico da tabela de Clientes do Protheus"
cSQL += Chr(10) + "		DECLARE @cFielTxNat	VARCHAR(10)			--Variavel que armazena o nome do campo que armazena se cobra ou nao um imposto (em NATUREZAS)"
cSQL += Chr(10) + "		DECLARE @cFielTxCli	VARCHAR(10)			--Variavel que armazena o nome do campo que armazena se cobra ou nao um imposto (em CLIENTES)"
cSQL += Chr(10) + "		DECLARE @cFielAlqTX VARCHAR(10)			--Variavel que armazena o nome do campo contendo aliquota do imposto"
cSQL += Chr(10) + "		DECLARE @cTxCliYes  VARCHAR(1)			--IDENTIFICADOR se determinado imposto é cobrado no campo @cFielTxCli"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "		/*1ºDefine os campos de impostos de natureza e cliente */"
cSQL += Chr(10) + "		/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "		If (@cTypeTaxe = 'IRRF')"
cSQL += Chr(10) + "			BEGIN"
cSQL += Chr(10) + "				SET @cFielTxNat = 'ED_CALCIRF'"
cSQL += Chr(10) + "				SET @cFielTxCli = 'A1_RECIRRF'"
cSQL += Chr(10) + "				SET @cFielAlqTX = 'ED_PERCIRF'"
cSQL += Chr(10) + "				SET @cTxCliYes = '1'"
cSQL += Chr(10) + "			END"
cSQL += Chr(10) + "		ELSE IF (@cTypeTaxe = 'ISS')"
cSQL += Chr(10) + "			BEGIN"
cSQL += Chr(10) + "				SET @cFielTxNat = 'ED_CALCISS'"
cSQL += Chr(10) + "				SET @cFielTxCli = 'A1_RECISS'"
cSQL += Chr(10) + "				SET @cFielAlqTX = '' --Nao tem. Retira o valor da INT_PARAM no final"
cSQL += Chr(10) + "				SET @cFielAlqTX = 'ED_INTISS'"
cSQL += Chr(10) + "				SET @cTxCliYes = '1'"
cSQL += Chr(10) + "			END"
cSQL += Chr(10) + "		ELSE IF (@cTypeTaxe = 'PIS')"
cSQL += Chr(10) + "			BEGIN"
cSQL += Chr(10) + "				SET @cFielTxNat = 'ED_CALCPIS'"
cSQL += Chr(10) + "				SET @cFielTxCli = 'A1_RECPIS'"
cSQL += Chr(10) + "				SET @cFielAlqTX = 'ED_PERCPIS'"
cSQL += Chr(10) + "				SET @cTxCliYes = 'S'"
cSQL += Chr(10) + "			END"
cSQL += Chr(10) + "		ELSE IF (@cTypeTaxe = 'COFINS')"
cSQL += Chr(10) + "			BEGIN"
cSQL += Chr(10) + "				SET @cFielTxNat = 'ED_CALCCOF'"
cSQL += Chr(10) + "				SET @cFielTxCli = 'A1_RECCOFI'"
cSQL += Chr(10) + "				SET @cFielAlqTX = 'ED_PERCCOF'"
cSQL += Chr(10) + "				SET @cTxCliYes = 'S'"
cSQL += Chr(10) + "			END"
cSQL += Chr(10) + "		ELSE IF (@cTypeTaxe = 'CSLL')"
cSQL += Chr(10) + "			BEGIN"
cSQL += Chr(10) + "				SET @cFielTxNat = 'ED_CALCCSL'"
cSQL += Chr(10) + "				SET @cFielTxCli = 'A1_RECCSLL'"
cSQL += Chr(10) + "				SET @cFielAlqTX = 'ED_PERCCSL'"
cSQL += Chr(10) + "				SET @cTxCliYes = 'S'"
cSQL += Chr(10) + "			END"
cSQL += Chr(10) + "		ELSE IF (@cTypeTaxe = 'INSS')"
cSQL += Chr(10) + "			BEGIN"
cSQL += Chr(10) + "				SET @cFielTxNat = 'ED_CALCINS'"
cSQL += Chr(10) + "				SET @cFielTxCli = 'A1_RECINSS'"
cSQL += Chr(10) + "				SET @cFielAlqTX = 'ED_PERCINS'"
cSQL += Chr(10) + "				SET @cTxCliYes = 'S'"
cSQL += Chr(10) + "			END"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "		/*2ºDefine o nome das tabelas						*/"
cSQL += Chr(10) + "		/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "		SET @cTableNat = 'SED' + @cEmpresa + '0' "
cSQL += Chr(10) + "		SET @cTableCLI = 'SA1' + @cEmpresa + '0' "
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "		/*3º Consulta a natureza, para verificar se gera	*/"
cSQL += Chr(10) + "		/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "		SET @cmd = 'SELECT @nQtd = COUNT(*) FROM '"
cSQL += Chr(10) + "		SET @cmd = @cmd + @cTableNat "
cSQL += Chr(10) + "		SET @cmd = @cmd + ' WHERE ED_FILIAL = ''' + @cED_FILIAL + ''''"
cSQL += Chr(10) + "		SET @cmd = @cmd + '		AND ED_CODIGO = ''' + @cNatureza + ''''"
cSQL += Chr(10) + "		SET @cmd = @cmd + '		AND ' + @cFielTxNat + ' = ''S'''"
cSQL += Chr(10) + "		SET @cmd = @cmd + '		AND D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "		EXEC sp_executesql @cmd,N'@nQtd INTEGER OUTPUT',@nQtd OUTPUT"
cSQL += Chr(10) + "		SET @nTotal = @nQtd"
cSQL += Chr(10) + "       	"
cSQL += Chr(10) + "		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "		/*4º Consulta o cliente, para verificar se gera	*/"
cSQL += Chr(10) + "		/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "		SET @cmd = 'SELECT @nQtd = COUNT(*) FROM '"
cSQL += Chr(10) + "		SET @cmd = @cmd + @cTableCLI"
cSQL += Chr(10) + "		SET @cmd = @cmd + ' WHERE A1_COD = ''' + @cCodCli + ''''"
cSQL += Chr(10) + "		SET @cmd = @cmd + ' AND A1_LOJA = ''' + @cLojCli + ''''"
cSQL += Chr(10) + "		SET @cmd = @cmd + ' AND ' + @cFielTxCli + ' = ''' + @cTxCliYes + ''' '"
cSQL += Chr(10) + "		SET @cmd = @cmd + '		AND D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "		EXEC sp_executesql @cmd,N'@nQtd INTEGER OUTPUT',@nQtd OUTPUT"
cSQL += Chr(10) + "		SET @nTotal =  @nTotal + @nQtd"
cSQL += Chr(10) + "	"     
cSQL += Chr(10) + "		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "		/*5º Se gera, entao obtem a aliquota do imposto	*/"
cSQL += Chr(10) + "		/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"      
cSQL += Chr(10) + "		If (@nTotal > 1) OR (@nTotal = 1 AND @cTypeTaxe = 'ISS')"
cSQL += Chr(10) + "			BEGIN"
cSQL += Chr(10) + "				If (@cTypeTaxe = 'ISS')"
cSQL += Chr(10) + "					BEGIN"
cSQL += Chr(10) + "						/*Se for ISS obtem a aliquota da INT_PARAM*/"
cSQL += Chr(10) + "						SET @cmd = 'SELECT @nAliq = ISNULL(CONVERT(FLOAT,PAR_CONTENT),0) FROM INT_PARAM '"
cSQL += Chr(10) + "	 					SET @cmd = @cmd + ' WHERE PAR_EMP = ' + convert(varchar,@cEmpresa)"
cSQL += Chr(10) + "	 					SET @cmd = @cmd + '     AND PAR_NOME = ''MV_ALIQISS'''"
cSQL += Chr(10) + "						EXEC sp_executesql @cmd,N'@nAliq FLOAT OUTPUT',@nAliq OUTPUT"
cSQL += Chr(10) + "					END"
cSQL += Chr(10) + "				ELSE"
cSQL += Chr(10) + "					BEGIN"
cSQL += Chr(10) + "						/*Do contrario, pega a aliquota da SED*/"
cSQL += Chr(10) + "						SET @cmd = 'SELECT @nAliq = ' + @cFielAlqTX + ' FROM '"
cSQL += Chr(10) + "						SET @cmd = @cmd + @cTableNat"
cSQL += Chr(10) + "						SET @cmd = @cmd + ' WHERE ED_FILIAL = ''' + @cED_FILIAL + ''''"
cSQL += Chr(10) + "						SET @cmd = @cmd + '		AND ED_CODIGO = ''' + @cNatureza + ''''"
cSQL += Chr(10) + "						SET @cmd = @cmd + '		AND D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "						EXEC sp_executesql @cmd,N'@nAliq FLOAT OUTPUT',@nAliq OUTPUT"
cSQL += Chr(10) + "					END"
cSQL += Chr(10) + "			END"
cSQL += Chr(10) + "	END"
ClsSqlApply("PR_ISTAXES",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_ValPcc                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "	if exists (select name from sysobjects where name = N'pr_ValPcc' and type = 'P') "
cSQL += Chr(10) + "	begin     "
cSQL += Chr(10) + "		drop procedure dbo.pr_ValPcc"
cSQL += Chr(10) + "	end "
ClsSqlApply("PR_VALPCC",cSQL,DROP)

cSQL := ""
cSQL += Chr(10) + "/* __________________________________________________________________________________________________ "
cSQL += Chr(10) + " //| objeto:      | pr_ValPcc                                                                      	|"
cSQL += Chr(10) + " //| Tipo:        | Procedure                                                                       	|"
cSQL += Chr(10) + " //| Since        | 19/07/2011                                                                      	|"
cSQL += Chr(10) + " //| Time         | 19:53 PM                                                                        	|" 
cSQL += Chr(10) + " //| Author:      | Cesar Bianchi                                                                   	|"
cSQL += Chr(10) + " //| Use:		  | Valida o saldo pendente de PCC													|"
cSQL += Chr(10) + " //|________________________________________________________________________________________________	|" 
cSQL += Chr(10) + " */   "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " CREATE PROCEDURE [dbo].[pr_ValPcc] "
cSQL += Chr(10) + "  (  "
cSQL += Chr(10) + "  	@cEmpresa		VARCHAR(2),		--Cod Empresa"
cSQL += Chr(10) + "  	@cE1_FILIAL		VARCHAR(2),		--Filial utilizada na SED"
cSQL += Chr(10) + "  	@cCodCli		VARCHAR("+ ClsTamX3("A1_COD") +"),		--Cliente"
cSQL += Chr(10) + "  	@cLojCli		VARCHAR(2),		--Loja Cliente"
cSQL += Chr(10) + "  	@cE1_VENCTO		VARCHAR(8),		--Vencimento"
cSQL += Chr(10) + "  	@cType			VARCHAR(3),		--Tipo de imposto do PCC (PIS,COF,CSS)"
cSQL += Chr(10) + "  	@nMin			FLOAT OUTPUT,"
cSQL += Chr(10) + "  	@nSaldo			FLOAT OUTPUT"
cSQL += Chr(10) + "  )  "
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + "  AS"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "  BEGIN  "
cSQL += Chr(10) + "  	/*Declaracao de variaveis*/"
cSQL += Chr(10) + "  	DECLARE @cmd		NVARCHAR(MAX)"
cSQL += Chr(10) + "  	DECLARE @cTableTit	VARCHAR(6)"
cSQL += Chr(10) + " 	"
cSQL += Chr(10) + " 	/*CONTROLE DEBUG-LOG*/"
cSQL += Chr(10) + " 	EXEC dbo.pr_IsLogDebug 'INICANDO PROCEDURE pr_VALPCC'"
cSQL += Chr(10) + " 	"
cSQL += Chr(10) + " 	/*Define o nome da tabela de titulos*/"
cSQL += Chr(10) + " 	SET @cTableTit = 'SE1' + @cEmpresa + '0'"
cSQL += Chr(10) + " 	"
cSQL += Chr(10) + " 	/*Obtem o valor minimo para faturar via MV_VL10925*/"
cSQL += Chr(10) + " 	SET @cmd = 'SELECT @nMin = ISNULL(CONVERT(FLOAT,PAR_CONTENT),5000) FROM INT_PARAM '"
cSQL += Chr(10) + " 	SET @cmd = @cmd + ' WHERE PAR_EMP = ' + convert(varchar,@cEmpresa)"
cSQL += Chr(10) + " 	SET @cmd = @cmd + '     AND PAR_NOME = ''MV_VL10925'''"
cSQL += Chr(10) + " 	EXEC sp_executesql @cmd,N'@nMin FLOAT OUTPUT',@nMin OUTPUT"
cSQL += Chr(10) + " 	"
cSQL += Chr(10) + " 	/*Obtem o saldo do cliente do referido imposto*/"
cSQL += Chr(10) + " 	SET @cmd = ' SELECT @nSaldo = ISNULL(SUM(E1_VALOR),0) ' "
cSQL += Chr(10) + " 	SET @cmd = @cmd + ' FROM ' + @cTableTit "
cSQL += Chr(10) + " 	SET @cmd = @cmd + ' WHERE E1_FILIAL = ''' + @cE1_FILIAL + ''''"
cSQL += Chr(10) + " 	SET @cmd = @cmd + ' AND E1_CLIENTE = ''' + @cCodCli + ''''"
cSQL += Chr(10) + " 	SET @cmd = @cmd + ' AND E1_LOJA = ''' + @cLojCli + ''''"
cSQL += Chr(10) + " 	SET @cmd = @cmd + ' AND E1_VENCTO BETWEEN ''' + SUBSTRING(@cE1_VENCTO,1,6) + '01'' AND ''' + SUBSTRING(@cE1_VENCTO,1,6) + '31'''"
cSQL += Chr(10) + " 	SET @cmd = @cmd + ' AND E1_TIPO NOT LIKE ''%-'''	"
cSQL += Chr(10) + " 	IF (@cType = 'PIS')"
cSQL += Chr(10) + " 		SET @cmd = @cmd + ' AND E1_SABTPIS <> 0 '"
cSQL += Chr(10) + " 	ELSE IF (@cType = 'COF')"
cSQL += Chr(10) + " 		SET @cmd = @cmd + ' AND E1_SABTCOF <> 0 '"
cSQL += Chr(10) + " 	ELSE IF (@cType = 'CSL')"
cSQL += Chr(10) + " 		SET @cmd = @cmd + ' AND E1_SABTCSL <> 0 '	"
cSQL += Chr(10) + " 	SET @cmd = @cmd + ' AND D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + " 	EXEC sp_executesql @cmd,N'@nSaldo FLOAT OUTPUT',@nSaldo OUTPUT 	"
cSQL += Chr(10) + " 	"
cSQL += Chr(10) + " 	/*CONTROLE DEBUG-LOG*/"
cSQL += Chr(10) + " 	EXEC dbo.pr_IsLogDebug 'FINALIZANDO PROCEDURE pr_VALPCC'"
cSQL += Chr(10) + " 	"
cSQL += Chr(10) + "  END"
ClsSqlApply("PR_VALPCC",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_UpdSalPCC                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "	if exists (select name from sysobjects where name = N'pr_UpdSalPCC' and type = 'P') "
cSQL += Chr(10) + "	begin     "
cSQL += Chr(10) + "		drop procedure dbo.pr_UpdSalPCC"
cSQL += Chr(10) + "	end "
ClsSqlApply("PR_UPDSALPCC",cSQL,DROP)

cSQL := ""
cSQL += Chr(10) + "/* __________________________________________________________________________________________________ "
cSQL += Chr(10) + " //| objeto:      | pr_UpdSalPCC                                                                    	|"
cSQL += Chr(10) + " //| Tipo:        | Procedure                                                                       	|"
cSQL += Chr(10) + " //| Since        | 19/07/2011                                                                      	|"
cSQL += Chr(10) + " //| Time         | 19:53 PM                                                                        	|" 
cSQL += Chr(10) + " //| Author:      | Cesar Bianchi                                                                   	|"
cSQL += Chr(10) + " //| Use:		  | Atualiza saldos pendentes de PCC												|"
cSQL += Chr(10) + " //|________________________________________________________________________________________________	|" 
cSQL += Chr(10) + " */   "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "CREATE PROCEDURE [dbo].[pr_UpdSalPCC] "
cSQL += Chr(10) + " (  "
cSQL += Chr(10) + " 	@cEmpresa	VARCHAR(2),		--Cod Empresa"
cSQL += Chr(10) + " 	@cE1_FILIAL VARCHAR(2),		--Filial utilizada na SED"
cSQL += Chr(10) + " 	@cCodCli	VARCHAR("+ ClsTamX3("A1_COD") +"),"
cSQL += Chr(10) + " 	@cLojCli	VARCHAR(2),"
cSQL += Chr(10) + " 	@cE1_VENCTO	VARCHAR(8),"
cSQL += Chr(10) + " 	@cTxType	VARCHAR(3)"
cSQL += Chr(10) + " )  "  
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + " AS"
cSQL += Chr(10) + " "
cSQL += Chr(10) + " BEGIN  "
cSQL += Chr(10) + " 	DECLARE @cmd			NVARCHAR(MAX)"
cSQL += Chr(10) + "		DECLARE @cTableTit		VARCHAR(6)"
cSQL += Chr(10) + "		DECLARE @error			NVARCHAR"
cSQL += Chr(10) + ""
cSQL += Chr(10) + "		/*CONTROLE DEBUG-LOG*/"
cSQL += Chr(10) + "		EXEC dbo.pr_IsLogDebug 'INICANDO PROCEDURE pr_UPDSALPCC'"
cSQL += Chr(10) + ""	
cSQL += Chr(10) + "		/*Define o nome da tabela de titulos*/"
cSQL += Chr(10) + "		SET @cTableTit = 'SE1' + @cEmpresa + '0'"
cSQL += Chr(10) + "	"	
cSQL += Chr(10) + "		/*Realiza o UPDATE do saldo do imposto na SE1*/"
cSQL += Chr(10) + "		SET @cmd = ' UPDATE ' + @cTableTit "
cSQL += Chr(10) + "		IF @cTxType = 'PIS'"
cSQL += Chr(10) + "			SET @cmd = @cmd + ' SET E1_SABTPIS = 0 '"
cSQL += Chr(10) + "		ELSE IF (@cTxType = 'COF')"
cSQL += Chr(10) + "			SET @cmd = @cmd + ' SET E1_SABTCOF = 0 '"
cSQL += Chr(10) + "		ELSE IF (@cTxType = 'CSL')"
cSQL += Chr(10) + "			SET @cmd = @cmd + ' SET E1_SABTCSL = 0 '"
cSQL += Chr(10) + "		SET @cmd = @cmd + ' WHERE E1_FILIAL = ''' + @cE1_FILIAL + ''''"
cSQL += Chr(10) + "		SET @cmd = @cmd + ' AND E1_CLIENTE = ''' + @cCodCli + ''''"
cSQL += Chr(10) + "		SET @cmd = @cmd + ' AND E1_LOJA = ''' + @cLojCli + ''''"
cSQL += Chr(10) + "		SET @cmd = @cmd + ' AND E1_VENCTO BETWEEN ''' + SUBSTRING(@cE1_VENCTO,1,6) + '01'' AND ''' + SUBSTRING(@cE1_VENCTO,1,6) + '31'''"
cSQL += Chr(10) + "		SET @cmd = @cmd + ' AND E1_TIPO NOT LIKE ''%-'''"
cSQL += Chr(10) + "		SET @cmd = @cmd + ' AND D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "		BEGIN TRANSACTION"
cSQL += Chr(10) + "		EXEC(@cmd)"
cSQL += Chr(10) + "		SELECT @error = @@error	"
cSQL += Chr(10) + "		IF(@error = 0 )"
cSQL += Chr(10) + "			COMMIT TRANSACTION"
cSQL += Chr(10) + "		Else"
cSQL += Chr(10) + "			BEGIN"
cSQL += Chr(10) + "				/*CONTROLE DEBUG-LOG*/"
cSQL += Chr(10) + "				EXEC dbo.pr_IsLogDebug '### pr_UPDSALPCC WARNING: Falha ao atualizar saldos. ROLLBACK EXECUTADO'"
cSQL += Chr(10) + "				ROLLBACK TRANSACTION"
cSQL += Chr(10) + "			END"
cSQL += Chr(10) + ""
cSQL += Chr(10) + "		/*CONTROLE DEBUG-LOG*/"
cSQL += Chr(10) + "		EXEC dbo.pr_IsLogDebug 'FINALIZANDO PROCEDURE pr_UPDSALPCC'"
cSQL += Chr(10) + "	END"
ClsSqlApply("PR_UPDSALPCC",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_CreateTaxes           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "	if exists (select name from sysobjects where name = N'pr_CreateTaxes' and type = 'P') "
cSQL += Chr(10) + "	begin     "
cSQL += Chr(10) + "		drop procedure dbo.pr_CreateTaxes"
cSQL += Chr(10) + "	end "
ClsSqlApply("PR_CREATETAXES",cSQL,DROP)

cSQL := ""
cSQL += Chr(10) + "/* __________________________________________________________________________________________________ "
cSQL += Chr(10) + " //| objeto:      | pr_CreateTaxes                                                                  	|"
cSQL += Chr(10) + " //| Tipo:        | Procedure                                                                       	|"
cSQL += Chr(10) + " //| Since        | 19/07/2011                                                                      	|"
cSQL += Chr(10) + " //| Time         | 19:53 PM                                                                        	|" 
cSQL += Chr(10) + " //| Author:      | Cesar Bianchi                                                                   	|"
cSQL += Chr(10) + " //| Use:		  | Cria os titulos de impostos (se houver)											|"
cSQL += Chr(10) + " //|     		  | (APENAS SE MV_RMCLATX = .T.														|"
cSQL += Chr(10) + " //|________________________________________________________________________________________________	|" 
cSQL += Chr(10) + " */   "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "CREATE PROCEDURE [dbo].[pr_CreateTaxes] 
cSQL += Chr(10) + " (  
cSQL += Chr(10) + " 	@cEmpresa	VARCHAR(2),		--Cod Empresa
cSQL += Chr(10) + " 	@cED_FILIAL VARCHAR(2),		--Filial utilizada na SED
cSQL += Chr(10) + " 	@oDadosXML	XML				--XML do titulo incluso na SE1
cSQL += Chr(10) + " ) 
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif 
cSQL += Chr(10) + " AS
cSQL += Chr(10) + " 
cSQL += Chr(10) + " BEGIN  
cSQL += Chr(10) + " 	DECLARE @cmd			NVARCHAR(MAX)
cSQL += Chr(10) + " 	DECLARE @nMin			FLOAT
cSQL += Chr(10) + " 	DECLARE @nSaldoCob		FLOAT		
cSQL += Chr(10) + " 	DECLARE @cVencISS		CHAR(1)
cSQL += Chr(10) + " 	DECLARE @cDia			VARCHAR(2)
cSQL += Chr(10) + " 	DECLARE @cNewVenc		VarChar(8)
cSQL += Chr(10) + " 	DECLARE @dDateAux		DateTime
cSQL += Chr(10) + " 	DECLARE @cmdXML			NVARCHAR(MAX)
cSQL += Chr(10) + " 	DECLARE @XMLNewTit		XML
cSQL += Chr(10) + " 	DECLARE @cCodCli		VARCHAR("+ ClsTamX3("A1_COD") +")
cSQL += Chr(10) + " 	DECLARE @cLojCli		VARCHAR(2)
cSQL += Chr(10) + " 	DECLARE @cNatureza		VARCHAR(10)
cSQL += Chr(10) + " 	DECLARE @cTableTit		VARCHAR(6)
cSQL += Chr(10) + " 	DECLARE @cTableNat		VARCHAR(6)
cSQL += Chr(10) + " 	DECLARE @cTablePag		VARCHAR(6)
cSQL += Chr(10) + " 	DECLARE @cTxOn			VARCHAR(MAX)
cSQL += Chr(10) + " 	DECLARE @nValor			FLOAT  	
cSQL += Chr(10) + " 	DECLARE @nTemISS		INTEGER
cSQL += Chr(10) + " 	DECLARE @nTemINSS		INTEGER
cSQL += Chr(10) + " 	DECLARE @nTemIRRF		INTEGER
cSQL += Chr(10) + " 	DECLARE @nTemCOF		INTEGER
cSQL += Chr(10) + " 	DECLARE @nTemPIS		INTEGER
cSQL += Chr(10) + " 	DECLARE @nTemCSLL		INTEGER
cSQL += Chr(10) + " 	DECLARE @nAliqISS		FLOAT
cSQL += Chr(10) + " 	DECLARE @nAliqINSS		FLOAT
cSQL += Chr(10) + " 	DECLARE @nAliqIRRF		FLOAT
cSQL += Chr(10) + " 	DECLARE @nAliqCOF		FLOAT
cSQL += Chr(10) + " 	DECLARE @nAliqPIS		FLOAT
cSQL += Chr(10) + " 	DECLARE @nAliqCSLL		FLOAT
cSQL += Chr(10) + " 		
cSQL += Chr(10) + " 	DECLARE @cE1_FILIAL		VARCHAR(2)
cSQL += Chr(10) + " 	DECLARE @cE1_PREFIXO	VARCHAR(3)
cSQL += Chr(10) + " 	DECLARE @cE1_NUM		VARCHAR(9)
cSQL += Chr(10) + " 	DECLARE @cE1_PARCELA	VARCHAR(3)
cSQL += Chr(10) + " 	DECLARE @cE1_TIPO		VARCHAR(3)
cSQL += Chr(10) + " 	DECLARE @cE1_NATUREZA	VARCHAR(10)
cSQL += Chr(10) + " 	DECLARE @cE1_EMISSAO	VARCHAR(8)
cSQL += Chr(10) + " 	DECLARE @cE1_VENCTO		VARCHAR(8)
cSQL += Chr(10) + " 	DECLARE @cE1_NOMCLI		VARCHAR(55)
cSQL += Chr(10) + " 	DECLARE @nE1_VALOR		FLOAT
cSQL += Chr(10) + " 	DECLARE @nE1_IDLAN		BIGINT
cSQL += Chr(10) + " 	DECLARE @cE1_NUMRA		VARCHAR(20)
cSQL += Chr(10) + " 	DECLARE @cE1_CCD		VARCHAR(9)
cSQL += Chr(10) + " 	DECLARE @cE1_ITEMD		VARCHAR(9)
cSQL += Chr(10) + " 	DECLARE @cE1_CLVLDB		VARCHAR(9)
cSQL += Chr(10) + "	    "
cSQL += Chr(10) + "		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "		/*0º Valida se esta funcionalidade esta ligada no parametro MV_RMCLATX*/
cSQL += Chr(10) + "		/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "		SET @cmd = 'SELECT @cTxOn = PAR_CONTENT FROM INT_PARAM '
cSQL += Chr(10) + "		SET @cmd = @cmd + ' WHERE PAR_EMP = ' + convert(varchar,@cEmpresa)
cSQL += Chr(10) + "		SET @cmd = @cmd + '     AND PAR_NOME = ''MV_RMCLATX'''
cSQL += Chr(10) + "		EXEC sp_executesql @cmd,N'@cTxOn VARCHAR(3) OUTPUT',@cTxOn OUTPUT	
cSQL += Chr(10) + "		
cSQL += Chr(10) + "		If SUBSTRING(UPPER(RTRIM(LTRIM(@cTxOn))),1,3) = '.T.'
cSQL += Chr(10) + "			BEGIN
cSQL += Chr(10) + "				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "				/*1º Carrega algumas variaveis necessarias as validacoes a partir do XML recebido*/
cSQL += Chr(10) + "				/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "				/*1.1 - Define o nome das tabelas*/
cSQL += Chr(10) + "				SET @cTableTit = 'SE1' + @cEmpresa + '0'
cSQL += Chr(10) + "	 			SET @cTableNat = 'SED' + @cEmpresa + '0'
cSQL += Chr(10) + "			 		
cSQL += Chr(10) + "				/*1.2 - Carrega a natureza do titulo gerado*/
cSQL += Chr(10) + "				SELECT  @cNatureza = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "				FROM @oDadosXML.nodes('/Table/Fields') tab(col)
cSQL += Chr(10) + "				WHERE tab.col.exist('FieldName/text()[.= " + '"E1_NATUREZ"' + "] ')= 1
cSQL += Chr(10) + "				
cSQL += Chr(10) + "				/*1.3 - Carrega o cliente do titulo gerado*/
cSQL += Chr(10) + "				SELECT  @cCodCli = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "				FROM @oDadosXML.nodes('/Table/Fields') tab(col)
cSQL += Chr(10) + "				WHERE tab.col.exist('FieldName/text()[.= " + '"E1_CLIENTE"' + "] ')= 1
cSQL += Chr(10) + "				
cSQL += Chr(10) + "				/*1.4 - Carrega a loja do cliente no titulo gerado*/
cSQL += Chr(10) + "				SELECT  @cLojCli = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "				FROM @oDadosXML.nodes('/Table/Fields') tab(col)
cSQL += Chr(10) + "				WHERE tab.col.exist('FieldName/text()[.= " + '"E1_LOJA"' + "] ')= 1	
cSQL += Chr(10) + "				
cSQL += Chr(10) + "				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "				/*2º Obtem os tipos de impostos que devem ser gerados, e suas respectivas aliquotas */
cSQL += Chr(10) + "				/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "				EXEC dbo.pr_IsTaxes @cEmpresa, @cED_FILIAL, @cNatureza, @cCodCli, @cLojCli, 'IRRF'		, @nTemIRRF OUTPUT	,@nAliqIRRF OUTPUT
cSQL += Chr(10) + "				EXEC dbo.pr_IsTaxes @cEmpresa, @cED_FILIAL, @cNatureza, @cCodCli, @cLojCli, 'ISS'		, @nTemISS OUTPUT	,@nAliqISS OUTPUT
cSQL += Chr(10) + "				EXEC dbo.pr_IsTaxes @cEmpresa, @cED_FILIAL, @cNatureza, @cCodCli, @cLojCli, 'PIS'		, @nTemPIS OUTPUT	,@nAliqPIS OUTPUT
cSQL += Chr(10) + "				EXEC dbo.pr_IsTaxes @cEmpresa, @cED_FILIAL, @cNatureza, @cCodCli, @cLojCli, 'COFINS'	, @nTemCOF OUTPUT	,@nAliqCOF OUTPUT
cSQL += Chr(10) + "				EXEC dbo.pr_IsTaxes @cEmpresa, @cED_FILIAL, @cNatureza, @cCodCli, @cLojCli, 'CSLL'		, @nTemCSLL OUTPUT	,@nAliqCSLL OUTPUT
cSQL += Chr(10) + "				EXEC dbo.pr_IsTaxes @cEmpresa, @cED_FILIAL, @cNatureza, @cCodCli, @cLojCli, 'INSS'		, @nTemINSS OUTPUT	,@nAliqINSS OUTPUT
cSQL += Chr(10) + "				
cSQL += Chr(10) + "				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "				/*3º Valida se os titulos de impostos devem ser criados	*/
cSQL += Chr(10) + "				/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "				IF (@nTemISS >= 1) OR (@nTemINSS > 1) OR (@nTemIRRF > 1) OR (@nTemCOF > 1) OR (@nTemPIS > 1) OR (@nTemCSLL > 1)
cSQL += Chr(10) + "					BEGIN
cSQL += Chr(10) + "						
cSQL += Chr(10) + "						/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "						/*4º Coleta dados do titulo gerado 	*/
cSQL += Chr(10) + "						/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "			 			/*4.1 - FILIAL*/
cSQL += Chr(10) + "			 			SELECT  @cE1_FILIAL = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "			 			FROM @oDadosXML.nodes('/Table/Fields') tab(col) 
cSQL += Chr(10) + "			 			WHERE tab.col.exist('FieldName/text()[.= " + '"E1_FILIAL"' + "] ')= 1
cSQL += Chr(10) + "					 	
cSQL += Chr(10) + "			 			/*4.2 - PREFIXO*/
cSQL += Chr(10) + "			 			SELECT  @cE1_PREFIXO = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "			 			FROM @oDadosXML.nodes('/Table/Fields') tab(col) 
cSQL += Chr(10) + "			 			WHERE tab.col.exist('FieldName/text()[.= " + '"E1_PREFIXO"' + "] ')= 1		 	
cSQL += Chr(10) + "					 	
cSQL += Chr(10) + "			 			/*4.3 - NUMERO*/
cSQL += Chr(10) + "			 			SELECT  @cE1_NUM = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "			 			FROM @oDadosXML.nodes('/Table/Fields') tab(col) 
cSQL += Chr(10) + "			 			WHERE tab.col.exist('FieldName/text()[.= " + '"E1_NUM"' + "] ')= 1
cSQL += Chr(10) + "					 	
cSQL += Chr(10) + "			 			/*4.4 - PARCELA*/
cSQL += Chr(10) + "			 			SELECT  @cE1_PARCELA = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "			 			FROM @oDadosXML.nodes('/Table/Fields') tab(col) 
cSQL += Chr(10) + "			 			WHERE tab.col.exist('FieldName/text()[.= " + '"E1_PARCELA"' + "] ')= 1
cSQL += Chr(10) + "					 	
cSQL += Chr(10) + "			 			/*4.4 - EMISSAO*/
cSQL += Chr(10) + "			 			SELECT  @cE1_EMISSAO = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "			 			FROM @oDadosXML.nodes('/Table/Fields') tab(col) 
cSQL += Chr(10) + "			 			WHERE tab.col.exist('FieldName/text()[.= " + '"E1_EMISSAO"' + "] ')= 1
cSQL += Chr(10) + "					 	
cSQL += Chr(10) + "			 			/*4.5 - VENCTO*/
cSQL += Chr(10) + "			 			SELECT  @cE1_VENCTO = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "			 			FROM @oDadosXML.nodes('/Table/Fields') tab(col) 
cSQL += Chr(10) + "			 			WHERE tab.col.exist('FieldName/text()[.= " + '"E1_VENCTO"' + "] ')= 1
cSQL += Chr(10) + "			 			
cSQL += Chr(10) + "	 					/*4.5 - VALOR*/
cSQL += Chr(10) + "			 			SELECT  @nE1_VALOR = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "			 			FROM @oDadosXML.nodes('/Table/Fields') tab(col) 
cSQL += Chr(10) + "			 			WHERE tab.col.exist('FieldName/text()[.= " + '"E1_VALOR"' + "] ')= 1
cSQL += Chr(10) + "					 	
cSQL += Chr(10) + "			 			/*4.6 - IDLAN*/
cSQL += Chr(10) + "			 			SELECT  @nE1_IDLAN = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "			 			FROM @oDadosXML.nodes('/Table/Fields') tab(col) 
cSQL += Chr(10) + "			 			WHERE tab.col.exist('FieldName/text()[.= " + '"E1_IDLAN"' + "] ')= 1
cSQL += Chr(10) + "					 	
cSQL += Chr(10) + "			 			/*4.7 - NUMRA*/
cSQL += Chr(10) + "			 			SELECT  @cE1_NUMRA = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "			 			FROM @oDadosXML.nodes('/Table/Fields') tab(col) 
cSQL += Chr(10) + "			 			WHERE tab.col.exist('FieldName/text()[.= " + '"E1_NUMRA"' + "] ')= 1
cSQL += Chr(10) + "					 	
cSQL += Chr(10) + "			 			/*4.8 - NOMECLI*/
cSQL += Chr(10) + "			 			SELECT  @cE1_NOMCLI = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "			 			FROM @oDadosXML.nodes('/Table/Fields') tab(col) 
cSQL += Chr(10) + "			 			WHERE tab.col.exist('FieldName/text()[.= " + '"E1_NOMCLI"' + "] ')= 1
cSQL += Chr(10) + "					 	
cSQL += Chr(10) + "			 			/*4.9 - CENTRO DE CUSTO*/
cSQL += Chr(10) + "			 			SELECT @cE1_CCD = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "			 			FROM @oDadosXML.nodes('/Table/Fields') tab(col) 
cSQL += Chr(10) + "			 			WHERE tab.col.exist('FieldName/text()[.= " + '"E1_CCD"' + "] ')= 1
cSQL += Chr(10) + "					 	
cSQL += Chr(10) + "			 			/*4.9 - ITEM CONTABIL*/
cSQL += Chr(10) + "			 			SELECT @cE1_ITEMD = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "			 			FROM @oDadosXML.nodes('/Table/Fields') tab(col) 
cSQL += Chr(10) + "			 			WHERE tab.col.exist('FieldName/text()[.= " + '"E1_ITEMD"' + "] ')= 1
cSQL += Chr(10) + "					 	
cSQL += Chr(10) + "			 			/*4.9 - CLASSE DE VALOR*/
cSQL += Chr(10) + "			 			SELECT @cE1_CLVLDB = tab.col.value('Content[1]','VARCHAR(255)') 
cSQL += Chr(10) + "			 			FROM @oDadosXML.nodes('/Table/Fields') tab(col) 
cSQL += Chr(10) + "			 			WHERE tab.col.exist('FieldName/text()[.= " + '"E1_CLVLDB"' + "] ')= 1
cSQL += Chr(10) + "					 	
cSQL += Chr(10) + "						/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "						/*5º Gera os Titulos de impostos		*/
cSQL += Chr(10) + "						/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "						/*5.1 - I.R.R.F*/
cSQL += Chr(10) + "						IF (@nTemIRRF > 1 )
cSQL += Chr(10) + "							BEGIN
cSQL += Chr(10) + "								/*Define variaveis do titulo de IRRF*/
cSQL += Chr(10) + "								SET @cE1_TIPO = 'IR-'
cSQL += Chr(10) + "								SET @cE1_NATUREZA = 'IRF'
cSQL += Chr(10) + "	 							SET @nValor = CAST(((@nE1_VALOR * @nAliqIRRF) / 100) AS DECIMAL(18,2))
cSQL += Chr(10) + "			 					
cSQL += Chr(10) + "	 							if (@nValor) > 0
cSQL += Chr(10) + "	 								BEGIN
cSQL += Chr(10) + "	 									/*Verifica se o valor do IRRF eh superior ao minimo via PARAMETRO MV_VLRETIR*/
cSQL += Chr(10) + "	 									SET @cmd = 'SELECT @nMin = CONVERT(FLOAT,PAR_CONTENT) FROM INT_PARAM '
cSQL += Chr(10) + "	 									SET @cmd = @cmd + ' WHERE PAR_EMP = ' + convert(varchar,@cEmpresa)
cSQL += Chr(10) + "	 									SET @cmd = @cmd + '     AND PAR_NOME = ''MV_VLRETIR'''
cSQL += Chr(10) + "	 									EXEC sp_executesql @cmd,N'@nMin FLOAT OUTPUT',@nMin OUTPUT
cSQL += Chr(10) + "	 									If (@nValor >= @nMin)
cSQL += Chr(10) + "	 										BEGIN
cSQL += Chr(10) + "	 											/*CONTROLE DEBUG-LOG*/
cSQL += Chr(10) + "												EXEC dbo.pr_IsLogDebug '### CREATETAXES: CRIANDO TITULO DE IRRF'
cSQL += Chr(10) + "			 									
cSQL += Chr(10) + "	 											/*Atualiza o campo de IRRF no titulo de origem*/
cSQL += Chr(10) + "	 											SET @cmd = 'UPDATE ' + @cTableTit 
cSQL += Chr(10) + "	 											SET @cmd = @cmd + ' SET E1_IRRF = ' + convert(varchar, @nValor) 
cSQL += Chr(10) + "	 											SET @cmd = @cmd + ' WHERE '
cSQL += Chr(10) + "	 											SET @cmd = @cmd + ' E1_FILIAL = ''' + @cE1_FILIAL + ''''
cSQL += Chr(10) + "	 											SET @cmd = @cmd + ' AND E1_IDLAN = ' + convert(varchar,@nE1_IDLAN)
cSQL += Chr(10) + "	 											SET @cmd = @cmd + ' AND D_E_L_E_T_ = '' ''' 
cSQL += Chr(10) + "	 											EXEC(@cmd)
cSQL += Chr(10) + "							 					
cSQL += Chr(10) + "												/*Monta o XML de inclusao do titulo IRRF na SE1*/
cSQL += Chr(10) + "	 											SET @cmdXML = '<Table>'
cSQL += Chr(10) + "	 											EXEC dbo.pr_AddNode 'E1_FILIAL'		,'C'	,@cE1_FILIAL	,@cmdXML OUTPUT 
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_PREFIXO'	,'C'	,@cE1_PREFIXO	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_NUM'		,'C'	,@cE1_NUM		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_PARCELA'	,'C'	,@cE1_PARCELA	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_TIPO'		,'C'	,@cE1_TIPO		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_NATUREZ'	,'C'	,@cE1_NATUREZA	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_CLIENTE'	,'C'	,@cCodCli		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_LOJA'		,'C'	,@cLojCli		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_NOMCLI'		,'C'	,@cE1_NOMCLI	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_EMISSAO'	,'C'	,@cE1_EMISSAO	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_EMIS1'		,'C'	,@cE1_EMISSAO	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_VENCORI'	,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_VENCTO'		,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_VENCREA'	,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_VALOR'		,'N'	,@nValor		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_IDLAN'		,'N'	,@nE1_IDLAN		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_SITUACA'	,'0'	,'0'			,@cmdXML OUTPUT					
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_SALDO'		,'N'	,@nValor		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_MOEDA'		,'N'	,'1'			,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_VLCRUZ'		,'N'	,@nValor		,@cmdXML OUTPUT				
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_STATUS'		,'C'	,'A'			,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_ORIGEM'		,'C'	,'S'			,@cmdXML OUTPUT 
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_CCD'		,'C'	,@cE1_CCD		,@cmdXML OUTPUT				
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_ITEMD'		,'C'	,@cE1_ITEMD		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_CLVLDB'		,'C'	,@cE1_CLVLDB	,@cmdXML OUTPUT
cSQL += Chr(10) + "												SET @cmdXML = @cmdXML + '</Table>'
cSQL += Chr(10) + "												SET @XMLNewTit = CONVERT(XML,@cmdXML)
cSQL += Chr(10) + "												EXEC dbo.pr_GrvXML @cTableTit, 'I', @XMLNewTit
cSQL += Chr(10) + "											END
cSQL += Chr(10) + "										ELSE
cSQL += Chr(10) + "											/*CONTROLE DEBUG-LOG*/
cSQL += Chr(10) + "											EXEC dbo.pr_IsLogDebug '### CREATETAXES: NAO DEVE GERAR TITULO DE IRRF POIS O VALOR EH INFERIOR AO (MV_VLRETIR)'
cSQL += Chr(10) + "									END
cSQL += Chr(10) + "							END
cSQL += Chr(10) + "								
cSQL += Chr(10) + "						/*5.2 - I.N.S.S. */
cSQL += Chr(10) + "						IF (@nTemINSS > 1)
cSQL += Chr(10) + "							BEGIN
cSQL += Chr(10) + "								/*Define variaveis do titulo de INSS*/
cSQL += Chr(10) + "								SET @cE1_TIPO = 'IN-'
cSQL += Chr(10) + "								SET @cE1_NATUREZA = 'INSS'	 					
cSQL += Chr(10) + "	 							SET @nValor = CAST(((@nE1_VALOR * @nAliqINSS) / 100) AS DECIMAL(18,2))
cSQL += Chr(10) + "			 					
cSQL += Chr(10) + "			 					
cSQL += Chr(10) + "			 					
cSQL += Chr(10) + "	 							if (@nValor) > 0
cSQL += Chr(10) + "	 								BEGIN
cSQL += Chr(10) + "	 									/*Verifica se o valor do INSS eh superior ao minimo via PARAMETRO MV_VLRETIN*/
cSQL += Chr(10) + "	 									SET @cmd = 'SELECT @nMin = CONVERT(FLOAT,PAR_CONTENT) FROM INT_PARAM '
cSQL += Chr(10) + "	 									SET @cmd = @cmd + ' WHERE PAR_EMP = ' + convert(varchar,@cEmpresa)
cSQL += Chr(10) + "	 									SET @cmd = @cmd + '     AND PAR_NOME = ''MV_VLRETIN'''
cSQL += Chr(10) + "	 									EXEC sp_executesql @cmd,N'@nMin FLOAT OUTPUT',@nMin OUTPUT
cSQL += Chr(10) + "	
cSQL += Chr(10) + "	 									If (@nValor >= @nMin)
cSQL += Chr(10) + "	 										BEGIN
cSQL += Chr(10) + "												/*CONTROLE DEBUG-LOG*/
cSQL += Chr(10) + "												EXEC dbo.pr_IsLogDebug '### CREATETAXES: CRIANDO TITULO DE INSS'
cSQL += Chr(10) + "	
cSQL += Chr(10) + "	 											/*Atualiza o campo de INSS no titulo de origem*/
cSQL += Chr(10) + "	 											SET @cmd = 'UPDATE ' + @cTableTit 
cSQL += Chr(10) + "	 											SET @cmd = @cmd + ' SET E1_INSS = ' + convert(varchar, @nValor) 
cSQL += Chr(10) + "	 											SET @cmd = @cmd + ' WHERE '
cSQL += Chr(10) + "	 											SET @cmd = @cmd + ' E1_FILIAL = ''' + @cE1_FILIAL + ''''
cSQL += Chr(10) + "	 											SET @cmd = @cmd + ' AND E1_IDLAN = ' + convert(varchar,@nE1_IDLAN)
cSQL += Chr(10) + "	 											SET @cmd = @cmd + ' AND D_E_L_E_T_ = '' ''' 
cSQL += Chr(10) + "	 											EXEC(@cmd)
cSQL += Chr(10) + "							 					
cSQL += Chr(10) + "												/*Monta o XML de inclusao do titulo IRRF na SE1*/
cSQL += Chr(10) + "	 											SET @cmdXML = '<Table>'
cSQL += Chr(10) + "	 											EXEC dbo.pr_AddNode 'E1_FILIAL'		,'C'	,@cE1_FILIAL	,@cmdXML OUTPUT 
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_PREFIXO'	,'C'	,@cE1_PREFIXO	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_NUM'		,'C'	,@cE1_NUM		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_PARCELA'	,'C'	,@cE1_PARCELA	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_TIPO'		,'C'	,@cE1_TIPO		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_NATUREZ'	,'C'	,@cE1_NATUREZA	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_CLIENTE'	,'C'	,@cCodCli		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_LOJA'		,'C'	,@cLojCli		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_NOMCLI'		,'C'	,@cE1_NOMCLI	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_EMISSAO'	,'C'	,@cE1_EMISSAO	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_EMIS1'		,'C'	,@cE1_EMISSAO	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_VENCORI'	,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_VENCTO'		,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_VENCREA'	,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_VALOR'		,'N'	,@nValor		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_IDLAN'		,'N'	,@nE1_IDLAN		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_SITUACA'	,'0'	,'0'			,@cmdXML OUTPUT					
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_SALDO'		,'N'	,@nValor		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_MOEDA'		,'N'	,'1'			,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_VLCRUZ'		,'N'	,@nValor		,@cmdXML OUTPUT				
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_STATUS'		,'C'	,'A'			,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_ORIGEM'		,'C'	,'S'			,@cmdXML OUTPUT 
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_CCD'		,'C'	,@cE1_CCD		,@cmdXML OUTPUT				
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_ITEMD'		,'C'	,@cE1_ITEMD		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E1_CLVLDB'		,'C'	,@cE1_CLVLDB	,@cmdXML OUTPUT
cSQL += Chr(10) + "												SET @cmdXML = @cmdXML + '</Table>'
cSQL += Chr(10) + "												SET @XMLNewTit = CONVERT(XML,@cmdXML)
cSQL += Chr(10) + "												EXEC dbo.pr_GrvXML @cTableTit, 'I', @XMLNewTit
cSQL += Chr(10) + "											END
cSQL += Chr(10) + "										ELSE
cSQL += Chr(10) + "											/*CONTROLE DEBUG-LOG*/
cSQL += Chr(10) + "											EXEC dbo.pr_IsLogDebug '### CREATETAXES: NAO DEVE GERAR TITULO DE INSS POIS O VALOR EH INFERIOR AO (MV_VLRETIN)'
cSQL += Chr(10) + "									END
cSQL += Chr(10) + "							END
cSQL += Chr(10) + "	
cSQL += Chr(10) + "						/*5.3 - I.S.S */
cSQL += Chr(10) + "						IF (@nTemISS > 0)
cSQL += Chr(10) + "							BEGIN
cSQL += Chr(10) + "								/*CONTROLE DEBUG-LOG*/
cSQL += Chr(10) + "								EXEC dbo.pr_IsLogDebug '### CREATETAXES: DEFININDO PARAMETROS DE TITULO DE I.S.S.'
cSQL += Chr(10) + "								
cSQL += Chr(10) + "								/*Define variaveis do titulo de ISS*/
cSQL += Chr(10) + "								SET @cE1_TIPO = 'TX'
cSQL += Chr(10) + "								SET @cE1_NATUREZA = 'ISS'
cSQL += Chr(10) + "	 							SET @nValor = CAST(((@nE1_VALOR * @nAliqISS) / 100) AS DECIMAL(18,2))
cSQL += Chr(10) + "								
cSQL += Chr(10) + "	 							/*Define a data de vencimento, de acordo com o parametro MV_VENCISS*/
cSQL += Chr(10) + "	 							SET @cmd = 'SELECT @cVencISS = SUBSTRING(PAR_CONTENT,1,1) FROM INT_PARAM '
cSQL += Chr(10) + "	 							SET @cmd = @cmd + ' WHERE PAR_EMP = ' + convert(varchar,@cEmpresa)
cSQL += Chr(10) + "	 							SET @cmd = @cmd + '     AND PAR_NOME = ''MV_VENCISS'''
cSQL += Chr(10) + "	 							EXEC sp_executesql @cmd,N'@cVencISS CHAR OUTPUT',@cVencISS OUTPUT
cSQL += Chr(10) + "	 							IF UPPER(@cVencISS) = 'Q'
cSQL += Chr(10) + "	 								/*TIPO Q = Vencimento ocorre no ultimo dia da quinzena subsequente a Emissao do titulo*/
cSQL += Chr(10) + "	 								BEGIN
cSQL += Chr(10) + "										SET @dDateAux = convert(datetime, @cE1_EMISSAO, 103)
cSQL += Chr(10) + "										IF Day(@dDateAux) <= 15
cSQL += Chr(10) + "											BEGIN
cSQL += Chr(10) + "												--Obtenho o ultimo dia do mes, pois esta na segunda quinzena
cSQL += Chr(10) + "												SET @dDateAux = DATEADD(s,-1,DATEADD(mm, DATEDIFF(m,0,@dDateAux)+1,0))
cSQL += Chr(10) + "												SET @cNewVenc = Convert(varchar, @dDateAux, 112)
cSQL += Chr(10) + "											END
cSQL += Chr(10) + "										ELSE
cSQL += Chr(10) + "											BEGIN
cSQL += Chr(10) + "												--Obtenho o ultimo dia do mes
cSQL += Chr(10) + "												SET @dDateAux = convert(datetime, @cE1_EMISSAO, 103) + 28							
cSQL += Chr(10) + "												SET @dDateAux = DATEADD(s,-1,DATEADD(mm, DATEDIFF(m,0,@dDateAux)+1,0))
cSQL += Chr(10) + "												
cSQL += Chr(10) + "												--Somo 1 para passar ao proximo mes
cSQL += Chr(10) + "												SET @dDateAux = @dDateAux + 1
cSQL += Chr(10) + "												SET @cNewVenc = Convert(varchar, @dDateAux, 112)
cSQL += Chr(10) + "												
cSQL += Chr(10) + "												--Define a data
cSQL += Chr(10) + "	 											SET @cNewVenc = SUBSTRING(@cNewVenc,1,6) + '15'
cSQL += Chr(10) + "											END
cSQL += Chr(10) + "	 								END
cSQL += Chr(10) + "			 						
cSQL += Chr(10) + "	 							ELSE IF UPPER(@cVencISS) = 'U'
cSQL += Chr(10) + "	 								/*TIPO U = Vencimento ocorre no ultimo dia do mes subsequente a Emissao do titulo*/
cSQL += Chr(10) + "	 								BEGIN
cSQL += Chr(10) + "	 									--Obtenho o ultimo dia do mes de vencimento
cSQL += Chr(10) + "										SET @dDateAux = convert(datetime, @cE1_EMISSAO, 103) + 28							
cSQL += Chr(10) + "										SET @dDateAux = DATEADD(s,-1,DATEADD(mm, DATEDIFF(m,0,@dDateAux)+1,0))
cSQL += Chr(10) + "												
cSQL += Chr(10) + "										--Somo 1 para passar ao proximo mes
cSQL += Chr(10) + "										SET @dDateAux = @dDateAux + 1
cSQL += Chr(10) + "										
cSQL += Chr(10) + "										--Obtenho o ultimo dia no proximo mes
cSQL += Chr(10) + "										SET @dDateAux = DATEADD(s,-1,DATEADD(mm, DATEDIFF(m,0,@dDateAux)+1,0))
cSQL += Chr(10) + "										
cSQL += Chr(10) + "										--Define a data
cSQL += Chr(10) + "										SET @cNewVenc = Convert(varchar, @dDateAux, 112)
cSQL += Chr(10) + "	 								END
cSQL += Chr(10) + "	 							 ELSE
cSQL += Chr(10) + "	 								/*TIPO E ou demais = Vencimento ocorre no mes subsquente ao mes de lançamento, no dia explicito no parametro MV_DIAISS*/
cSQL += Chr(10) + "	 								BEGIN
cSQL += Chr(10) + "	 									--Obtenho o ultimo dia do mes
cSQL += Chr(10) + "										SET @dDateAux = convert(datetime, @cE1_EMISSAO, 103) + 28							
cSQL += Chr(10) + "										SET @dDateAux = DATEADD(s,-1,DATEADD(mm, DATEDIFF(m,0,@dDateAux)+1,0))
cSQL += Chr(10) + "										
cSQL += Chr(10) + "										--Somo 1 para passar ao proximo mes
cSQL += Chr(10) + "										SET @dDateAux = @dDateAux + 1
cSQL += Chr(10) + "										SET @cNewVenc = Convert(varchar, @dDateAux, 112)
cSQL += Chr(10) + "			 																					
cSQL += Chr(10) + "										--Coleta o dia de vencimento do ISS (MV_DIAISS) e substitui no mes obtido.
cSQL += Chr(10) + "										SET @cmd = 'SELECT @cDia = PAR_CONTENT FROM INT_PARAM '
cSQL += Chr(10) + "	 									SET @cmd = @cmd + ' WHERE PAR_EMP = ' + convert(varchar,@cEmpresa)
cSQL += Chr(10) + "	 									SET @cmd = @cmd + '     AND PAR_NOME = ''MV_DIAISS'''
cSQL += Chr(10) + "	 									EXEC sp_executesql @cmd,N'@cDia VARCHAR(2) OUTPUT',@cDia OUTPUT
cSQL += Chr(10) + "			 							
cSQL += Chr(10) + "	 									--Define a data
cSQL += Chr(10) + "	 									SET @cNewVenc = SUBSTRING(@cNewVenc,1,6) + @cDia
cSQL += Chr(10) + "	 								END
cSQL += Chr(10) + "			 						
cSQL += Chr(10) + "								/*Verifica se o ISS eh gerado como contas a pagar na SE2*/
cSQL += Chr(10) + "								IF (@nTemISS = 1)
cSQL += Chr(10) + "									BEGIN
cSQL += Chr(10) + "										IF (@nValor) > 0
cSQL += Chr(10) + "											BEGIN
cSQL += Chr(10) + "												/*CONTROLE DEBUG-LOG*/
cSQL += Chr(10) + "												EXEC dbo.pr_IsLogDebug '### CREATETAXES: CRIANDO TITULO DE ISS NO CONTAS A PAGAR (SE2)'
cSQL += Chr(10) + "												
cSQL += Chr(10) + "												/*Define a tabela de contas a pagar*/
cSQL += Chr(10) + "												SET @cTablePag = 'SE2' + @cEmpresa + '0'
cSQL += Chr(10) + "												
cSQL += Chr(10) + "												/*Atualiza o campo de ISS no titulo de origem*/
cSQL += Chr(10) + "												SET @cmd = 'UPDATE ' + @cTableTit 
cSQL += Chr(10) + "												SET @cmd = @cmd + ' SET E1_ISS = ' + convert(varchar, @nValor) 
cSQL += Chr(10) + "												SET @cmd = @cmd + ' WHERE '
cSQL += Chr(10) + "												SET @cmd = @cmd + ' E1_FILIAL = ''' + @cE1_FILIAL + ''''
cSQL += Chr(10) + "												SET @cmd = @cmd + ' AND E1_IDLAN = ' + convert(varchar,@nE1_IDLAN)
cSQL += Chr(10) + "												SET @cmd = @cmd + ' AND D_E_L_E_T_ = '' ''' 
cSQL += Chr(10) + "												EXEC(@cmd)
cSQL += Chr(10) + "							 					
cSQL += Chr(10) + "												/*Monta o XML de inclusao do titulo ISS na SE2*/
cSQL += Chr(10) + "												SET @cmdXML = '<Table>'
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_FILIAL'		,'C'	,@cE1_FILIAL		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_PREFIXO'	,'C'	,@cE1_PREFIXO		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_NUM'		,'C'	,@cE1_NUM			,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_PARCELA'	,'C'	,@cE1_PARCELA		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_NATUREZ'	,'C'	,@cE1_NATUREZA		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_TIPO'		,'C'	,@cE1_TIPO			,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_EMISSAO'	,'C'	,@cE1_EMISSAO		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_VALOR'		,'N'	,@nValor			,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_VENCTO'		,'C'	,@cNewVenc			,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_SALDO'		,'N'	,@nValor			,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_VENCREA'	,'C'	,@cNewVenc			,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_VENCORI'	,'C'	,@cNewVenc			,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_FORNECE'	,'C'	,'MUNIC '			,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_LOJA'		,'C'	,'00'				,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_NOMFOR'		,'C'	,'MUNICIPIO'		,@cmdXML OUTPUT
cSQL += Chr(10) + "												EXEC dbo.pr_AddNode 'E2_MOEDA'		,'N'	,'1'				,@cmdXML OUTPUT
cSQL += Chr(10) + "												SET @cmdXML = @cmdXML + '</Table>'
cSQL += Chr(10) + "												SET @XMLNewTit = CONVERT(XML,@cmdXML)
cSQL += Chr(10) + "												EXEC dbo.pr_GrvXML @cTablePag, 'I', @XMLNewTit
cSQL += Chr(10) + "											END
cSQL += Chr(10) + "									END
cSQL += Chr(10) + "								ELSE IF (@nTemISS = 2)
cSQL += Chr(10) + "									BEGIN
cSQL += Chr(10) + "										/*Atualiza o campo de ISS no titulo de origem*/
cSQL += Chr(10) + "										SET @cmd = 'UPDATE ' + @cTableTit 
cSQL += Chr(10) + "										SET @cmd = @cmd + ' SET E1_ISS = ' + convert(varchar, @nValor) 
cSQL += Chr(10) + "										SET @cmd = @cmd + ' WHERE '
cSQL += Chr(10) + "										SET @cmd = @cmd + ' E1_FILIAL = ''' + @cE1_FILIAL + ''''
cSQL += Chr(10) + "										SET @cmd = @cmd + ' AND E1_IDLAN = ' + convert(varchar,@nE1_IDLAN)
cSQL += Chr(10) + "										SET @cmd = @cmd + ' AND D_E_L_E_T_ = '' ''' 
cSQL += Chr(10) + "										EXEC(@cmd)
cSQL += Chr(10) + "										/*
cSQL += Chr(10) + "										.
cSQL += Chr(10) + "										OBS SEGUNDO INFORMACOES DO N3-CONTROL, CENARIOS AONDE O CLIENTE NAO RETEM ISS E A NATURA RETEM,
cSQL += Chr(10) + "										OS MESMOS DEVERIAM SER COBRADOS NA SE1. POREM EM TESTES ISSO NAO SE REPRODUZIU.
cSQL += Chr(10) + "										DESTA FORMA ESTAMOS MANTENDO SEM ESTE COMPORTAMENTO TAMBEM.
cSQL += Chr(10) + "										.
cSQL += Chr(10) + "										*/
cSQL += Chr(10) + "									END
cSQL += Chr(10) + "							END
cSQL += Chr(10) + "						
cSQL += Chr(10) + "						/*5.4 - P.I.S */
cSQL += Chr(10) + "						IF (@nTemPIS > 1)
cSQL += Chr(10) + "							BEGIN									
cSQL += Chr(10) + "								/*Obtem o saldo e valor minimo para faturar o ISS*/
cSQL += Chr(10) + "								/*E verifica se o SALDO é superior ou igual ao LIMITE MV_VL10925*/
cSQL += Chr(10) + "								EXEC dbo.pr_ValPcc @cEmpresa, @cE1_FILIAL, @cCodCli, @cLojCli, @cE1_VENCTO, 'PIS', @nMin OUTPUT	,@nSaldoCob OUTPUT
cSQL += Chr(10) + "								SET @nSaldoCob = @nSaldoCob + @nE1_VALOR
cSQL += Chr(10) + "								If @nSaldoCob >= @nMin
cSQL += Chr(10) + "									BEGIN
cSQL += Chr(10) + "										/*CONTROLE DEBUG-LOG*/
cSQL += Chr(10) + "										EXEC dbo.pr_IsLogDebug '### CREATETAXES: CRIANDO TITULO DE PIS'
cSQL += Chr(10) + "								
cSQL += Chr(10) + "										/*Define variaveis do titulo de ISS*/
cSQL += Chr(10) + "										SET @cE1_TIPO = 'PI-'
cSQL += Chr(10) + "										SET @cE1_NATUREZA = 'PIS'
cSQL += Chr(10) + "	 									SET @nValor = CAST(((@nSaldoCob * @nAliqPIS) / 100) AS DECIMAL(18,2))
cSQL += Chr(10) + "										
cSQL += Chr(10) + "										/*Monta o XML de inclusao do titulo PIS na SE1*/
cSQL += Chr(10) + "										SET @cmdXML = '<Table>'
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_FILIAL'		,'C'	,@cE1_FILIAL	,@cmdXML OUTPUT 
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_PREFIXO'	,'C'	,@cE1_PREFIXO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_NUM'		,'C'	,@cE1_NUM		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_PARCELA'	,'C'	,@cE1_PARCELA	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_TIPO'		,'C'	,@cE1_TIPO		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_NATUREZ'	,'C'	,@cE1_NATUREZA	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_CLIENTE'	,'C'	,@cCodCli		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_LOJA'		,'C'	,@cLojCli		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_NOMCLI'		,'C'	,@cE1_NOMCLI	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_EMISSAO'	,'C'	,@cE1_EMISSAO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_EMIS1'		,'C'	,@cE1_EMISSAO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VENCORI'	,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VENCTO'		,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VENCREA'	,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VALOR'		,'N'	,@nValor		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_IDLAN'		,'N'	,@nE1_IDLAN		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_SITUACA'	,'0'	,'0'			,@cmdXML OUTPUT					
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_SALDO'		,'N'	,@nValor		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_MOEDA'		,'N'	,'1'			,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VLCRUZ'		,'N'	,@nValor		,@cmdXML OUTPUT				
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_STATUS'		,'C'	,'A'			,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_ORIGEM'		,'C'	,'S'			,@cmdXML OUTPUT 
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_CCD'		,'C'	,@cE1_CCD		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_ITEMD'		,'C'	,@cE1_ITEMD		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_CLVLDB'		,'C'	,@cE1_CLVLDB	,@cmdXML OUTPUT
cSQL += Chr(10) + "										SET @cmdXML = @cmdXML + '</Table>'
cSQL += Chr(10) + "										SET @XMLNewTit = CONVERT(XML,@cmdXML)
cSQL += Chr(10) + "										EXEC dbo.pr_GrvXML @cTableTit, 'I', @XMLNewTit
cSQL += Chr(10) + "										
cSQL += Chr(10) + "										/*Atualiza saldos de PCC*/
cSQL += Chr(10) + "										EXEC dbo.pr_UpdSalPCC @cEmpresa, @cE1_FILIAL, @cCodCli, @cLojCli, @cE1_VENCTO, 'PIS'
cSQL += Chr(10) + "									END
cSQL += Chr(10) + "								ELSE
cSQL += Chr(10) + "									/*CONTROLE DEBUG-LOG*/
cSQL += Chr(10) + "									EXEC dbo.pr_IsLogDebug '### CREATETAXES: NAO CRIOU TITULO DE PIS POIS SALDO ATUAL É INFERIOR AO MINIMO (MV_VL10925)'
cSQL += Chr(10) + "							END
cSQL += Chr(10) + "	
cSQL += Chr(10) + "						/*5.5 - C.O.F.I.N.S */
cSQL += Chr(10) + "						IF (@nTemCOF > 1)
cSQL += Chr(10) + "							BEGIN									
cSQL += Chr(10) + "								/*Obtem o saldo e valor minimo para faturar o COFINS*/
cSQL += Chr(10) + "								/*E verifica se o SALDO é superior ou igual ao LIMITE MV_VL10925*/
cSQL += Chr(10) + "								EXEC dbo.pr_ValPcc @cEmpresa, @cE1_FILIAL, @cCodCli, @cLojCli, @cE1_VENCTO, 'COF', @nMin OUTPUT	,@nSaldoCob OUTPUT
cSQL += Chr(10) + "								SET @nSaldoCob = @nSaldoCob + @nE1_VALOR
cSQL += Chr(10) + "								If @nSaldoCob >= @nMin
cSQL += Chr(10) + "									BEGIN
cSQL += Chr(10) + "										/*CONTROLE DEBUG-LOG*/
cSQL += Chr(10) + "										EXEC dbo.pr_IsLogDebug '### CREATETAXES: CRIANDO TITULO DE COFINS'
cSQL += Chr(10) + "								
cSQL += Chr(10) + "										/*Define variaveis do titulo de ISS*/
cSQL += Chr(10) + "										SET @cE1_TIPO = 'CF-'
cSQL += Chr(10) + "										SET @cE1_NATUREZA = 'COF'
cSQL += Chr(10) + "	 									SET @nValor = CAST(((@nSaldoCob * @nAliqCOF) / 100) AS DECIMAL(18,2))
cSQL += Chr(10) + "										
cSQL += Chr(10) + "										/*Monta o XML de inclusao do titulo PIS na SE1*/
cSQL += Chr(10) + "										SET @cmdXML = '<Table>'
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_FILIAL'		,'C'	,@cE1_FILIAL	,@cmdXML OUTPUT 
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_PREFIXO'	,'C'	,@cE1_PREFIXO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_NUM'		,'C'	,@cE1_NUM		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_PARCELA'	,'C'	,@cE1_PARCELA	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_TIPO'		,'C'	,@cE1_TIPO		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_NATUREZ'	,'C'	,@cE1_NATUREZA	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_CLIENTE'	,'C'	,@cCodCli		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_LOJA'		,'C'	,@cLojCli		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_NOMCLI'		,'C'	,@cE1_NOMCLI	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_EMISSAO'	,'C'	,@cE1_EMISSAO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_EMIS1'		,'C'	,@cE1_EMISSAO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VENCORI'	,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VENCTO'		,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VENCREA'	,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VALOR'		,'N'	,@nValor		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_IDLAN'		,'N'	,@nE1_IDLAN		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_SITUACA'	,'0'	,'0'			,@cmdXML OUTPUT					
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_SALDO'		,'N'	,@nValor		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_MOEDA'		,'N'	,'1'			,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VLCRUZ'		,'N'	,@nValor		,@cmdXML OUTPUT				
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_STATUS'		,'C'	,'A'			,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_ORIGEM'		,'C'	,'S'			,@cmdXML OUTPUT 
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_CCD'		,'C'	,@cE1_CCD		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_ITEMD'		,'C'	,@cE1_ITEMD		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_CLVLDB'		,'C'	,@cE1_CLVLDB	,@cmdXML OUTPUT
cSQL += Chr(10) + "										SET @cmdXML = @cmdXML + '</Table>'
cSQL += Chr(10) + "										SET @XMLNewTit = CONVERT(XML,@cmdXML)
cSQL += Chr(10) + "										EXEC dbo.pr_GrvXML @cTableTit, 'I', @XMLNewTit
cSQL += Chr(10) + "										
cSQL += Chr(10) + "										/*Atualiza saldos de PCC*/
cSQL += Chr(10) + "										EXEC dbo.pr_UpdSalPCC @cEmpresa, @cE1_FILIAL, @cCodCli, @cLojCli, @cE1_VENCTO, 'COF'
cSQL += Chr(10) + "									END
cSQL += Chr(10) + "								ELSE
cSQL += Chr(10) + "									/*CONTROLE DEBUG-LOG*/
cSQL += Chr(10) + "									EXEC dbo.pr_IsLogDebug '### CREATETAXES: NAO CRIOU TITULO DE COFINS POIS SALDO ATUAL É INFERIOR AO MINIMO (MV_VL10925)'
cSQL += Chr(10) + "							END				
cSQL += Chr(10) + "							
cSQL += Chr(10) + "						/*5.6 - C.S.L.L. */
cSQL += Chr(10) + "						IF (@nTemCSLL > 1)
cSQL += Chr(10) + "							BEGIN									
cSQL += Chr(10) + "								/*Obtem o saldo e valor minimo para faturar o COFINS*/
cSQL += Chr(10) + "								/*E verifica se o SALDO é superior ou igual ao LIMITE MV_VL10925*/
cSQL += Chr(10) + "								EXEC dbo.pr_ValPcc @cEmpresa, @cE1_FILIAL, @cCodCli, @cLojCli, @cE1_VENCTO, 'CSL', @nMin OUTPUT	,@nSaldoCob OUTPUT
cSQL += Chr(10) + "								SET @nSaldoCob = @nSaldoCob + @nE1_VALOR
cSQL += Chr(10) + "								If @nSaldoCob >= @nMin
cSQL += Chr(10) + "									BEGIN
cSQL += Chr(10) + "										/*CONTROLE DEBUG-LOG*/
cSQL += Chr(10) + "										EXEC dbo.pr_IsLogDebug '### CREATETAXES: CRIANDO TITULO DE CSLL'
cSQL += Chr(10) + "								
cSQL += Chr(10) + "										/*Define variaveis do titulo de ISS*/
cSQL += Chr(10) + "										SET @cE1_TIPO = 'CS-'
cSQL += Chr(10) + "										SET @cE1_NATUREZA = 'CSLL'
cSQL += Chr(10) + "	 									SET @nValor = CAST(((@nSaldoCob * @nAliqCSLL) / 100) AS DECIMAL(18,2))
cSQL += Chr(10) + "										
cSQL += Chr(10) + "										/*Monta o XML de inclusao do titulo PIS na SE1*/
cSQL += Chr(10) + "										SET @cmdXML = '<Table>'
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_FILIAL'		,'C'	,@cE1_FILIAL	,@cmdXML OUTPUT 
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_PREFIXO'	,'C'	,@cE1_PREFIXO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_NUM'		,'C'	,@cE1_NUM		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_PARCELA'	,'C'	,@cE1_PARCELA	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_TIPO'		,'C'	,@cE1_TIPO		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_NATUREZ'	,'C'	,@cE1_NATUREZA	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_CLIENTE'	,'C'	,@cCodCli		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_LOJA'		,'C'	,@cLojCli		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_NOMCLI'		,'C'	,@cE1_NOMCLI	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_EMISSAO'	,'C'	,@cE1_EMISSAO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_EMIS1'		,'C'	,@cE1_EMISSAO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VENCORI'	,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VENCTO'		,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VENCREA'	,'C'	,@cE1_VENCTO	,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VALOR'		,'N'	,@nValor		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_IDLAN'		,'N'	,@nE1_IDLAN		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_SITUACA'	,'0'	,'0'			,@cmdXML OUTPUT					
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_SALDO'		,'N'	,@nValor		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_MOEDA'		,'N'	,'1'			,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_VLCRUZ'		,'N'	,@nValor		,@cmdXML OUTPUT				
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_STATUS'		,'C'	,'A'			,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_ORIGEM'		,'C'	,'S'			,@cmdXML OUTPUT 
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_CCD'		,'C'	,@cE1_CCD		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_ITEMD'		,'C'	,@cE1_ITEMD		,@cmdXML OUTPUT
cSQL += Chr(10) + "										EXEC dbo.pr_AddNode 'E1_CLVLDB'		,'C'	,@cE1_CLVLDB	,@cmdXML OUTPUT
cSQL += Chr(10) + "										SET @cmdXML = @cmdXML + '</Table>'
cSQL += Chr(10) + "										SET @XMLNewTit = CONVERT(XML,@cmdXML)
cSQL += Chr(10) + "										EXEC dbo.pr_GrvXML @cTableTit, 'I', @XMLNewTit
cSQL += Chr(10) + "										
cSQL += Chr(10) + "										/*Atualiza saldos de PCC*/
cSQL += Chr(10) + "										EXEC dbo.pr_UpdSalPCC @cEmpresa, @cE1_FILIAL, @cCodCli, @cLojCli, @cE1_VENCTO, 'CSL'
cSQL += Chr(10) + "									END
cSQL += Chr(10) + "								ELSE
cSQL += Chr(10) + "									/*CONTROLE DEBUG-LOG*/
cSQL += Chr(10) + "									EXEC dbo.pr_IsLogDebug '### CREATETAXES: NAO CRIOU TITULO DE CSLL POIS SALDO ATUAL É INFERIOR AO MINIMO (MV_VL10925)'
cSQL += Chr(10) + "							END
cSQL += Chr(10) + "					END
cSQL += Chr(10) + "				ELSE
cSQL += Chr(10) + "					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "					/*CONTROLE DEBUG-LOG*/
cSQL += Chr(10) + "					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
cSQL += Chr(10) + "					EXEC dbo.pr_IsLogDebug '### CREATETAXES: NAO EXISTEM IMPOSTOS A SEREM GERADOS'
cSQL += Chr(10) + "			END
cSQL += Chr(10) + "	END
cSQL += Chr(10) + "	"
ClsSqlApply("PR_CREATETAXES",cSQL,PROC)
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_Cliente (Clientes)                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "	if exists (select name from sysobjects where name = N'pr_Cliente' and type = 'P') "
cSQL += Chr(10) + "	begin     "
cSQL += Chr(10) + "		drop procedure dbo.pr_Cliente"
cSQL += Chr(10) + "	end "
ClsSqlApply("PR_CLIENTE",cSQL,DROP)

cSQL := "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 08/05/2008"
cSQL += Chr(10) + "-- Description:	Procedure - Efetua a manutencao (inclusao, alteracao e exclusao) "
cSQL += Chr(10) + "--              na tabela SA1 (Clientes) do Protheus"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "create procedure dbo.pr_Cliente"
cSQL += Chr(10) + "	@cOperacao varchar(1),"
cSQL += Chr(10) + "	@nID int,"
cSQL += Chr(10) + "	@cEmpresa varchar(2),"
cSQL += Chr(10) + "	@cA1_FILIAL varchar(2),"
cSQL += Chr(10) + "	@cA1_COD varchar("+ ClsTamX3("A1_COD") +"),"
cSQL += Chr(10) + "	@cA1_LOJA varchar(2),"
cSQL += Chr(10) + "	@cA1_NOME varchar(40),"
cSQL += Chr(10) + "	@cA1_PESSOA varchar(1),"
cSQL += Chr(10) + "	@cA1_NREDUZ varchar(20),"
cSQL += Chr(10) + "	@cA1_END varchar(140),"
cSQL += Chr(10) + "	@cA1_TIPO varchar(1),"
cSQL += Chr(10) + "	@cA1_MUN varchar(" + ClsTamX3("A1_MUN")+ "),"
If cPaisLoc == "MEX"
	cSQL += Chr(10) + "	@cA1_EST varchar(5),"
	cSQL += Chr(10) + "	@cA1_ESTC varchar(5),"
	cSQL += Chr(10) + "	@cA1_ESTE varchar(5),"
Else // "BRA", "PTG", "COL"
	cSQL += Chr(10) + "	@cA1_EST varchar(2),"
	cSQL += Chr(10) + "	@cA1_ESTC varchar(2),"
	cSQL += Chr(10) + "	@cA1_ESTE varchar(2),"
EndIf
cSQL += Chr(10) + "	@cA1_BAIRRO varchar(30),"
cSQL += Chr(10) + "	@cA1_ESTADO varchar(20),"
cSQL += Chr(10) + "	@cA1_CEP varchar(9),"
cSQL += Chr(10) + "	@cA1_TEL varchar(15),"
cSQL += Chr(10) + "	@cA1_TELEX varchar(10),"
cSQL += Chr(10) + "	@cA1_FAX varchar(15),"
cSQL += Chr(10) + "	@cA1_ENDCOB varchar(140),"
cSQL += Chr(10) + "	@cA1_PAIS varchar(3),"
cSQL += Chr(10) + "	@cA1_ENDENT varchar(140),"
cSQL += Chr(10) + "	@cA1_CONTATO varchar(15),"
cSQL += Chr(10) + "	@cA1_CGC varchar(14),"
cSQL += Chr(10) + "	@cA1_INSCR varchar(18),"
cSQL += Chr(10) + "	@cA1_INSCRM varchar(18),"
cSQL += Chr(10) + "	@cA1_RG varchar(15),"
cSQL += Chr(10) + "	@cA1_DTNASC varchar(8),"
cSQL += Chr(10) + "	@cA1_BAIRROC varchar(30),"
cSQL += Chr(10) + "	@cA1_CEPC varchar(9),"
cSQL += Chr(10) + "	@cA1_MUNC varchar(15),"
cSQL += Chr(10) + "	@cA1_BAIRROE varchar(30),"
cSQL += Chr(10) + "	@cA1_CEPE varchar(9),"
cSQL += Chr(10) + "	@cA1_MUNE varchar(15),"
cSQL += Chr(10) + "	@cA1_EMAIL varchar(30),"
cSQL += Chr(10) + "	@cA1_MSBLQL varchar(1),"
cSQL += Chr(10) + "	@cA1_ORIGEM varchar(2)"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES") 
	//Realiza validacao com FieldPos pois A1_NOMEPESSOA eh um "campo padrao de usuario - UPDMEX"
	cSQL += ","
	cSQL += Chr(10) + "	@cA1_NOMEPES varchar(20)"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += ","
	cSQL += Chr(10) + "	@cA1_NOMEMAT varchar(20)"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += ","
	cSQL += Chr(10) + "	@cA1_NOMEPAT varchar(20)"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += ","
	cSQL += Chr(10) + "	@cA1_CURP varchar(18)"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += ","
	cSQL += Chr(10) + "	@cA1_NROINT varchar(15)"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += ","
	cSQL += Chr(10) + "	@cA1_COD_MUN varchar(5)"
EndIf
cSQL += ","
cSQL += Chr(10) + "	@cGrupo varchar(2),"
cSQL += Chr(10) + "	@cPRFilial varchar(12)"
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + "as"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	declare @nRecno  nvarchar(20)"
cSQL += Chr(10) + "	declare @cTabela varchar(6)"
cSQL += Chr(10) + "	declare @cmd	 varchar(3826)"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	--variáveis para tratamento de log exclusivo para Triggers"
cSQL += Chr(10) + "	declare @user	 nvarchar(55)"
cSQL += Chr(10) + "	declare @dtproc	 varchar(10)"
cSQL += Chr(10) + "	declare @hrproc	 varchar(8)"
cSQL += Chr(10) + "	declare @objname varchar(100)"
cSQL += Chr(10) + "	declare @error	 int"
cSQL += Chr(10) + "	declare @cChave  nvarchar(15)"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	if @cGrupo IS NOT NULL"
cSQL += Chr(10) + "	begin"
cSQL += Chr(10) + "		set @cEmpresa = @cGrupo"
cSQL += Chr(10) + "		set @cA1_FILIAL = @cPRFilial"
cSQL += Chr(10) + "	end"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "	/* Compoe o nome da tabela */"
cSQL += Chr(10) + "	set @cEmpresa = rtrim(ltrim(@cEmpresa))"
cSQL += Chr(10) + "	if (len(@cEmpresa) = 1)"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			set @cEmpresa = '0' + @cEmpresa"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "	set @cTabela = 'SA1'+@cEmpresa+'0'"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	--Busca a filial correta (compartilhada ou exclusiva)"
cSQL += Chr(10) + "	exec dbo.pr_INT_XFILIAL	@cEmpresa, 'SA1', @cA1_FILIAL, @cA1_FILIAL output"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	--tratamento de log"
cSQL += Chr(10) + "	set @user		= 'RM'"
cSQL += Chr(10) + "	set @dtproc		= Convert(varchar(10), getdate(), 103)"
cSQL += Chr(10) + "	set @hrproc		= Convert(varchar(8), getdate(), 108)"
cSQL += Chr(10) + "	set @objname    = 'Processamento efetuado pela rotina '+Object_Name(@@procid)"
cSQL += Chr(10) + "	set @error		= 0"
cSQL += Chr(10) + "	set @cChave		= ltrim(rtrim(convert(varchar(15),@nID)))"
cSQL += Chr(10) + " "	
cSQL += Chr(10) + "	/* Verifica se a tabela existe */"
cSQL += Chr(10) + "	if (SELECT count(name) FROM sysobjects WHERE name = @cTabela) > 0"
cSQL += Chr(10) + "		begin "
cSQL += Chr(10) + "			if (@cOperacao = 'I') or (@cOperacao = 'U') --Inclusao ou Alteracao"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					-- Preenche com espacos em branco no final da variavel de acordo com o tamanho do campo"
cSQL += Chr(10) + "					set @cA1_FILIAL = (select dbo.padr('A1_FILIAL', @cA1_FILIAL , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_COD = (select dbo.padr('A1_COD', @cA1_COD , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_LOJA = (select dbo.padr('A1_LOJA', @cA1_LOJA , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_NOME = (select dbo.padr('A1_NOME', @cA1_NOME , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_PESSOA = (select dbo.padr('A1_PESSOA', @cA1_PESSOA , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_NREDUZ = (select dbo.padr('A1_NREDUZ', @cA1_NREDUZ , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_END = (select dbo.padr('A1_END', @cA1_END , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_TIPO = (select dbo.padr('A1_TIPO', @cA1_TIPO , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_MUN = (select dbo.padr('A1_MUN', @cA1_MUN , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_EST = (select dbo.padr('A1_EST', @cA1_EST , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_BAIRRO = (select dbo.padr('A1_BAIRRO', @cA1_BAIRRO , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_ESTADO = (select dbo.padr('A1_ESTADO', @cA1_ESTADO , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_CEP = (select dbo.padr('A1_CEP', @cA1_CEP , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_TEL = (select dbo.padr('A1_TEL', @cA1_TEL , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_TELEX = (select dbo.padr('A1_TELEX', @cA1_TELEX , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_FAX = (select dbo.padr('A1_FAX', @cA1_FAX , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_ENDCOB = (select dbo.padr('A1_ENDCOB', @cA1_ENDCOB , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_PAIS = (select dbo.padr('A1_PAIS', @cA1_PAIS , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_ENDENT = (select dbo.padr('A1_ENDENT', @cA1_ENDENT , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_CONTATO = (select dbo.padr('A1_CONTATO', @cA1_CONTATO , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_CGC = (select dbo.padr('A1_CGC', @cA1_CGC , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_INSCR = (select dbo.padr('A1_INSCR', @cA1_INSCR , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_INSCRM = (select dbo.padr('A1_INSCRM', @cA1_INSCRM , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_RG = (select dbo.padr('A1_RG', @cA1_RG , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_DTNASC = (select dbo.padr('A1_DTNASC', @cA1_DTNASC , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_BAIRROC = (select dbo.padr('A1_BAIRROC', @cA1_BAIRROC , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_CEPC = (select dbo.padr('A1_CEPC', @cA1_CEPC , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_MUNC = (select dbo.padr('A1_MUNC', @cA1_MUNC , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_ESTC = (select dbo.padr('A1_ESTC', @cA1_ESTC , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_BAIRROE = (select dbo.padr('A1_BAIRROE', @cA1_BAIRROE , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_CEPE = (select dbo.padr('A1_CEPE', @cA1_CEPE , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_MUNE = (select dbo.padr('A1_MUNE', @cA1_MUNE , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_ESTE = (select dbo.padr('A1_ESTE', @cA1_ESTE , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_EMAIL = (select dbo.padr('A1_EMAIL', @cA1_EMAIL , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_MSBLQL = (select dbo.padr('A1_MSBLQL', @cA1_MSBLQL , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_ORIGEM = (select dbo.padr('A1_ORIGEM', @cA1_ORIGEM , NULL, @cTabela))"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES")
	cSQL += Chr(10) + "					set @cA1_NOMEPES = (select dbo.padr('A1_NOMEPES', @cA1_NOMEPES , NULL, @cTabela))"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "					set @cA1_NOMEMAT = (select dbo.padr('A1_NOMEMAT', @cA1_NOMEMAT , NULL, @cTabela))"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "					set @cA1_NOMEPAT = (select dbo.padr('A1_NOMEPAT', @cA1_NOMEPAT , NULL, @cTabela))"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += Chr(10) + "					set @cA1_CURP = (select dbo.padr('A1_CURP', @cA1_CURP , NULL, @cTabela))"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "					set @cA1_NROINT = (select dbo.padr('A1_NROINT', @cA1_NROINT , NULL, @cTabela))"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "					set @cA1_COD_MUN = (select dbo.padr('A1_COD_MUN', @cA1_COD_MUN , NULL, @cTabela))"
EndIF
cSQL += Chr(10) + " "
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_NOME e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_NOME output"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_NREDUZ e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_NREDUZ output"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_END e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_END output"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_MUN e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_MUN output"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_BAIRRO e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_BAIRRO output"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_ENDCOB e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_ENDCOB output"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_BAIRROC e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_BAIRROC output"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_MUNC e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_MUNC output"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_ENDENT e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_ENDENT output"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_BAIRROE e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_BAIRROE output"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_MUNE e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_MUNE output"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_CONTATO e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_CONTATO output"
cSQL += Chr(10) + "					"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES")
	cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_NOMEPES e faz o tratamento necessario para nao dar erro"
	cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_NOMEPES output"
	cSQL += Chr(10) + "					"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_NOMEMAT e faz o tratamento necessario para nao dar erro"
	cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_NOMEMAT output"
	cSQL += Chr(10) + "					"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_NOMEPAT e faz o tratamento necessario para nao dar erro"
	cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_NOMEPAT output"
	cSQL += Chr(10) + "					"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_CURP e faz o tratamento necessario para nao dar erro"
	cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_CURP output"
	cSQL += Chr(10) + "					"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo A1_NROINT e faz o tratamento necessario para nao dar erro"
	cSQL += Chr(10) + "					exec dbo.pr_INT_Aspas @cA1_NROINT output"
	cSQL += Chr(10) + "					"
EndIf
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			else"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					-- Preenche com espacos em branco no final da variavel de acordo com o tamanho do campo"
cSQL += Chr(10) + "					set @cA1_FILIAL = (select dbo.padr('A1_FILIAL', @cA1_FILIAL , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_COD = (select dbo.padr('A1_COD', @cA1_COD , NULL, @cTabela))"
cSQL += Chr(10) + "					set @cA1_LOJA = (select dbo.padr('A1_LOJA', @cA1_LOJA , NULL, @cTabela))"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + " "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "			if (@cOperacao = 'I') --Inclusao"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					/* Antes de inserir verifica se ainda nao existe o registro */"
cSQL += Chr(10) + " 				"
cSQL += Chr(10) + "					set @cmd = 'select count(A1_COD) as qtd from '+@cTabela+' where ((A1_FILIAL = '''+@cA1_FILIAL+''' and A1_COD = '''+@cA1_COD+''' and A1_LOJA = '''+@cA1_LOJA+''') or (A1_FILIAL = '''+@cA1_FILIAL+''' and A1_CGC = ''' + @cA1_CGC +''' and A1_CGC ='' '')) and D_E_L_E_T_ = '' ''' "
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					if object_id('tempdb..#tb_tempCL') is not null"
cSQL += Chr(10) + "						begin"
cSQL += Chr(10) + "							drop table #tb_tempCL"
cSQL += Chr(10) + "						end"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					/* criando a tabela temporária que vai armazenar o resultado da query */"
cSQL += Chr(10) + "					create table #tb_tempCL (qtd int)"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					/* inserindo o resultado na tabela temporária */"
cSQL += Chr(10) + "					insert #tb_tempCL execute(@cmd)"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					if (select qtd from #tb_tempCL) = 0  --Verifica se ainda nao existe o registro na tabela SA1"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "						begin"
cSQL += Chr(10) + "							/* Busca o proximo recno disponivel */"
cSQL += Chr(10) + "							set @cmd = 'select isnull(max(R_E_C_N_O_), 0) from '+@cTabela"
cSQL += Chr(10) + "							"
cSQL += Chr(10) + "							if object_id('tempdb..#tb_tempCL1') is not null"
cSQL += Chr(10) + "								begin"
cSQL += Chr(10) + "									drop table #tb_tempCL1"
cSQL += Chr(10) + "								end"
cSQL += Chr(10) + "							"
cSQL += Chr(10) + "							/* criando a tabela temporária que vai armazenar o resultado da query */"
cSQL += Chr(10) + "							create table #tb_tempCL1 (qtd nvarchar(20))"
cSQL += Chr(10) + "							"
cSQL += Chr(10) + "							/* inserindo o resultado na tabela temporária */"
cSQL += Chr(10) + "							insert #tb_tempCL1 execute(@cmd)"
cSQL += Chr(10) + "							set @nRecno = (select qtd from #tb_tempCL1)"
cSQL += Chr(10) + "							set @nRecno = @nRecno+1"
cSQL += Chr(10) + "							"
cSQL += Chr(10) + "							/* Verifica se o recno esta disponivel */"
cSQL += Chr(10) + "							exec dbo.pr_TopConnVerif @nRecno output, @cTabela"
cSQL += Chr(10) + "							/* Efetua a Inclusao */"
cSQL += Chr(10) + "							set @cmd = 'insert into ' + @cTabela"
cSQL += Chr(10) + "							set @cmd = @cmd + ' (A1_FILIAL,A1_COD,A1_LOJA,A1_NOME,A1_PESSOA,A1_NREDUZ,A1_END,A1_TIPO,A1_MUN,'"
cSQL += Chr(10) + "							set @cmd = @cmd + 'A1_EST,A1_BAIRRO,A1_ESTADO,A1_CEP,A1_TEL,A1_TELEX,A1_FAX,A1_ENDCOB,A1_PAIS,A1_ENDENT,'"
cSQL += Chr(10) + "							set @cmd = @cmd + 'A1_CONTATO,A1_CGC,A1_INSCR,A1_INSCRM,A1_RG,A1_DTNASC,A1_BAIRROC,A1_CEPC,A1_MUNC,A1_ESTC,'"
cSQL += Chr(10) + "							set @cmd = @cmd + 'A1_BAIRROE,A1_CEPE,A1_MUNE,A1_ESTE,A1_EMAIL,A1_MSBLQL,A1_ORIGEM,'"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES")
	cSQL += Chr(10) + "							set @cmd = @cmd + 'A1_NOMEPES,'"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "							set @cmd = @cmd + 'A1_NOMEMAT,'"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "							set @cmd = @cmd + 'A1_NOMEPAT,'"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += Chr(10) + "							set @cmd = @cmd + 'A1_CURP,'"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "							set @cmd = @cmd + 'A1_NROINT,'"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "							set @cmd = @cmd + 'A1_COD_MUN,'"	
EndIf
cSQL += Chr(10) + "							set @cmd = @cmd + 'R_E_C_N_O_)'"
cSQL += Chr(10) + "							set @cmd = @cmd + ' values ('''+@cA1_FILIAL+''','''+@cA1_COD+''','''+@cA1_LOJA+''','''+@cA1_NOME+''','"
cSQL += Chr(10) + "							set @cmd = @cmd + ''''+@cA1_PESSOA+''','''+@cA1_NREDUZ+''','''+@cA1_END+''','''+@cA1_TIPO+''','''+@cA1_MUN+''','"
cSQL += Chr(10) + "							set @cmd = @cmd + ''''+@cA1_EST+''','''+@cA1_BAIRRO+''','''+@cA1_ESTADO+''','''+@cA1_CEP+''','''+@cA1_TEL+''','"
cSQL += Chr(10) + "							set @cmd = @cmd + ''''+@cA1_TELEX+''','''+@cA1_FAX+''','''+@cA1_ENDCOB+''','''+@cA1_PAIS+''','''+@cA1_ENDENT+''','"
cSQL += Chr(10) + "							set @cmd = @cmd + ''''+@cA1_CONTATO+''','''+@cA1_CGC+''','''+@cA1_INSCR+''','''+@cA1_INSCRM+''','''+@cA1_RG+''','"
cSQL += Chr(10) + "							set @cmd = @cmd + ''''+@cA1_DTNASC+''','''+@cA1_BAIRROC+''','''+@cA1_CEPC+''','''+@cA1_MUNC+''','''+@cA1_ESTC+''','"
cSQL += Chr(10) + "							set @cmd = @cmd + ''''+@cA1_BAIRROE+''','''+@cA1_CEPE+''','''+@cA1_MUNE+''','''+@cA1_ESTE+''','''+@cA1_EMAIL+''','"
cSQL += Chr(10) + "							set @cmd = @cmd + ''''+@cA1_MSBLQL+''','''+@cA1_ORIGEM+''','"
If ClsVersion("CLI_PRIMEIRONOME") .and.  ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES")
	cSQL += Chr(10) + "							set @cmd = @cmd + ''''+@cA1_NOMEPES+''','"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "							set @cmd = @cmd + ''''+@cA1_NOMEMAT+''','"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "							set @cmd = @cmd + ''''+@cA1_NOMEPAT+''','"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += Chr(10) + "							set @cmd = @cmd + ''''+@cA1_CURP+''','"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "							set @cmd = @cmd + ''''+@cA1_NROINT+''','"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "							set @cmd = @cmd + ''''+@cA1_COD_MUN+''','" 
EndIf
cSQL += Chr(10) + "							set @cmd = @cmd + convert(varchar,@nRecno)+')'"
cSQL += Chr(10) + "							exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "							--commit"
cSQL += Chr(10) + "							set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "							exec( @cmd )"
cSQL += Chr(10) + "							"
cSQL += Chr(10) + "							-- Atualiza o registro da tabela INT_CLIENTE, para STATUS 2=Processado"
cSQL += Chr(10) + "							update dbo.INT_CLIENTE set CLI_STATUSIMPORT = '2' where CLI_ID = @nID"
cSQL += Chr(10) + "						end"
cSQL += Chr(10) + "					else"
cSQL += Chr(10) + "						begin"
cSQL += Chr(10) + "						-- Atualiza o registro da tabela INT_CLIENTE, informando a inconsistência existente"
cSQL += Chr(10) + "						update dbo.INT_CLIENTE set CLI_STATUSIMPORT = '3', CLI_OBSIMPORT = 'Registro ja existente na tabela '+@cTabela+'. Não é permitido incluir registro duplicado.'"
cSQL += Chr(10) + "							where CLI_ID = @nID"
cSQL += Chr(10) + "						end"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			else if (@cOperacao = 'U') --Alteracao"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					/* Efetua a Alteracao */"
cSQL += Chr(10) + "					set @cmd = 'update ' + @cTabela + ' set'"
cSQL += Chr(10) + "					set @cmd = @cmd + ' A1_FILIAL = '''+@cA1_FILIAL+''',A1_COD = '''+@cA1_COD+''',A1_LOJA = '''+@cA1_LOJA+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_NOME = '''+@cA1_NOME+''',A1_PESSOA = '''+@cA1_PESSOA+''',A1_NREDUZ = '''+@cA1_NREDUZ+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_END = '''+@cA1_END+''',A1_TIPO = '''+@cA1_TIPO+''',A1_MUN = '''+@cA1_MUN+''',A1_EST = '''+@cA1_EST+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_BAIRRO = '''+@cA1_BAIRRO+''',A1_ESTADO = '''+@cA1_ESTADO+''',A1_CEP = '''+@cA1_CEP+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_TEL = '''+@cA1_TEL+''',A1_TELEX = '''+@cA1_TELEX+''',A1_FAX = '''+@cA1_FAX+''',A1_ENDCOB = '''+@cA1_ENDCOB+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_PAIS = '''+@cA1_PAIS+''',A1_ENDENT = '''+@cA1_ENDENT+''',A1_CONTATO = '''+@cA1_CONTATO+''',A1_CGC = '''+@cA1_CGC+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_INSCR = '''+@cA1_INSCR+''',A1_INSCRM = '''+@cA1_INSCRM+''',A1_RG = '''+@cA1_RG+''',A1_DTNASC = '''+@cA1_DTNASC+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_BAIRROC = '''+@cA1_BAIRROC+''',A1_CEPC = '''+@cA1_CEPC+''',A1_MUNC = '''+@cA1_MUNC+''',A1_ESTC = '''+@cA1_ESTC+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_BAIRROE = '''+@cA1_BAIRROE+''',A1_CEPE = '''+@cA1_CEPE+''',A1_MUNE = '''+@cA1_MUNE+''',A1_ESTE = '''+@cA1_ESTE+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_EMAIL = '''+@cA1_EMAIL+''',A1_MSBLQL = '''+@cA1_MSBLQL+''',A1_ORIGEM = '''+@cA1_ORIGEM+''''"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES")
	cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_NOMEPES = ''' + @cA1_NOMEPES+''''"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_NOMEMAT = ''' + @cA1_NOMEMAT+''''"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_NOMEPAT = ''' + @cA1_NOMEPAT+''''"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_CURP = ''' + @cA1_CURP+''''"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_NROINT = ''' + @cA1_NROINT+''''"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "					set @cmd = @cmd + ',A1_COD_MUN = '''+@cA1_COD_MUN+''''"
EndIf
cSQL += Chr(10) + "					set @cmd = @cmd + ' where A1_FILIAL = '''+@cA1_FILIAL+''' and A1_COD = '''+@cA1_COD+''' and A1_LOJA = '''+@cA1_LOJA+''' and D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "					exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "					--commit"
cSQL += Chr(10) + "					set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "					exec( @cmd )"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					-- Atualiza o registro da tabela INT_CLIENTE, para STATUS 2=Processado"
cSQL += Chr(10) + "					update dbo.INT_CLIENTE set CLI_STATUSIMPORT = '2' where CLI_ID = @nID"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			else if (@cOperacao = 'D') --Exclusao"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					/* Efetua a Exclusao Lógica */"
cSQL += Chr(10) + "					set @cmd = 'update ' + @cTabela + ' set D_E_L_E_T_ = ''*'', R_E_C_D_E_L_ = R_E_C_N_O_'"
cSQL += Chr(10) + "					set @cmd = @cmd + ' where A1_FILIAL = '''+@cA1_FILIAL+''' and A1_COD = '''+@cA1_COD+''' and A1_LOJA = '''+@cA1_LOJA+''' and D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "					exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "					--commit"
cSQL += Chr(10) + "					set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "					exec( @cmd )"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					-- Atualiza o registro da tabela INT_CLIENTE, para STATUS 2=Processado"
cSQL += Chr(10) + "					update dbo.INT_CLIENTE set CLI_STATUSIMPORT = '2' where CLI_ID = @nID"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			else"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					update dbo.INT_CLIENTE set CLI_STATUSIMPORT = '3', CLI_OBSIMPORT = 'Opcao desconhecida inserida no campo [CLI_PROCIMPORT]'"
cSQL += Chr(10) + "						where CLI_ID = @nID"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "	else"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			-- Atualiza o registro da tabela INT_CLIENTE, informando a inconsistência existente"
cSQL += Chr(10) + "			update dbo.INT_CLIENTE set CLI_STATUSIMPORT = '3', CLI_OBSIMPORT = 'A tabela ['+@cTabela+'] não existe. Verifique se a empresa informada no campo [CLI_COLIGADA] está correta.'"
cSQL += Chr(10) + "				where CLI_ID = @nID"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	--Transação de Log - gravação da tabela LOG_TRANSACTION"
cSQL += Chr(10) + "	begin transaction"
cSQL += Chr(10) + "		exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'D'"
cSQL += Chr(10) + "	commit"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "end"
ClsSqlApply("PR_CLIENTE",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_ContasReceber (Contas a Receber)     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "	if exists (select name from sysobjects where name = N'pr_ContasReceber' and type = 'P') "
cSQL += Chr(10) + "	begin     "
cSQL += Chr(10) + "		drop procedure dbo.pr_ContasReceber"
cSQL += Chr(10) + "	end "
ClsSqlApply("PR_CONTASRECEBER",cSQL,DROP)

cSQL := "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 28/05/2008"
cSQL += Chr(10) + "-- Description:	Procedure - Efetua a inclusao na tabela INT_TITULO (tabela de integracao de Contas a Receber)"
cSQL += Chr(10) + "--              e SE1 (Contas a Receber) do Protheus"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + " "
cSQL += Chr(10) + "CREATE procedure [dbo].[pr_ContasReceber]"
cSQL += Chr(10) + "	@cOperacao varchar(1),"
cSQL += Chr(10) + "	@nID int,"
cSQL += Chr(10) + "	@cEmpresa varchar(2),"
cSQL += Chr(10) + "	@cE1_FILIAL varchar(12),"
cSQL += Chr(10) + "	@cE1_PREFIXO varchar(3),"
cSQL += Chr(10) + "	@cE1_NUM varchar(9),"
cSQL += Chr(10) + "	@cE1_NRDOC varchar(23),"
cSQL += Chr(10) + "	@nE1_IDLAN bigint, --Definido como Tipo BIGINT para tratar problema de convercao com a funcao CONVERT do SQL"
cSQL += Chr(10) + "	@cE1_PARCELA varchar(2),"
cSQL += Chr(10) + "	@cE1_TIPO varchar(3),"
cSQL += Chr(10) + "	@cE1_NATUREZ varchar(10),"
cSQL += Chr(10) + "	@cE1_CLIENTE varchar("+ ClsTamX3("A1_COD") +"),"
cSQL += Chr(10) + "	@cE1_LOJA varchar(2),"
cSQL += Chr(10) + "	@cE1_NOMCLI varchar(20),"
cSQL += Chr(10) + "	@cE1_EMISSAO varchar(8),"
cSQL += Chr(10) + "	@cE1_VENCTO varchar(8),"
cSQL += Chr(10) + "	@cE1_VENCREA varchar(8),"
cSQL += Chr(10) + "	@nE1_VALOR float,"
cSQL += Chr(10) + "	@cE1_BAIXA varchar(8),"
cSQL += Chr(10) + "	@cE1_HIST varchar(255),"
cSQL += Chr(10) + "	@cE1_CCD varchar(9),"
cSQL += Chr(10) + "	@cE1_SITUACA varchar(1),"
cSQL += Chr(10) + "	@nE1_SALDO float,"
cSQL += Chr(10) + "	@nE1_DECRESC float,"
cSQL += Chr(10) + "	@nE1_MULTA float,"
cSQL += Chr(10) + "	@nE1_MULTDIA float,"
cSQL += Chr(10) + "	@nE1_JUROS float,"
cSQL += Chr(10) + "	@nE1_VALLIQ float,"
cSQL += Chr(10) + "	@cE1_VENCORI varchar(8),"
cSQL += Chr(10) + "	@nE1_VALJUR float,"
cSQL += Chr(10) + "	@nE1_PORCJUR float,"
cSQL += Chr(10) + "	@nE1_MOEDA float,"
cSQL += Chr(10) + "	@nE1_VLCRUZ float,"
cSQL += Chr(10) + "	@cE1_STATUS varchar(1),"
cSQL += Chr(10) + "	@cE1_ORIGEM varchar(8),"
cSQL += Chr(10) + "	@cE1_NUMRA varchar(20),"
cSQL += Chr(10) + "	@nE1_VLBOLSA float,"
cSQL += Chr(10) + "	@nE1_IDAPLIC float,"
cSQL += Chr(10) + "	@nE1_VLMULTA float,"
cSQL += Chr(10) + "	@cE1_ITEMD varchar(9), --Item contabil"
cSQL += Chr(10) + "	@cE1_CLVLDB varchar(9), --Classe de valor"
cSQL += Chr(10) + "	@nE1_VLBOLP float,"
cSQL += Chr(10) + "	@cE1_PORTADO varchar(3),"
cSQL += Chr(10) + "	@cE1_AGEDEP varchar(5),"
cSQL += Chr(10) + "	@cE1_CONTA varchar(10),"
cSQL += Chr(10) + "	@cE1_NUMBCO varchar(20),"
cSQL += Chr(10) + "	@cE1_SERVICO varchar(10),"
cSQL += Chr(10) + "	@nE1_IDBOLET bigint, --Definido como Tipo BIGINT para tratar problema de convercao com a funcao CONVERT do SQL"
cSQL += Chr(10) + "	@nE1_NUMINSC bigint, --Definido como Tipo BIGINT para tratar problema de convercao com a funcao CONVERT do SQL"
cSQL += Chr(10) + "	@nE1_PROCEL float"
If ClsVersion("TIT_VALORFIES")
	cSQL += ","
	cSQL += Chr(10) + "	@nE1_VLFIES float"
EndIf
If ClsVersion("TIT_TURMA")
	cSQL += ","
	cSQL += Chr(10) + "	@cE1_TURMA varchar(20)"
EndIf
If ClsVersion("TIT_PRODUTO")
	cSQL += ","
	cSQL += Chr(10) + "	@cE1_PRODUTO varchar(15)"
EndIf
If ClsVersion("TIT_NENSINO")
	cSQL += ","
	cSQL += Chr(10) + "	@nE1_NIVENS float"
EndIf
If ClsVersion("TIT_PLNPAG")
	cSQL += ","
	cSQL += Chr(10) + "	@cE1_PLNPAG varchar(10)"
EndIf
cSQL += Chr(10) + "	"
cSQL += ","
cSQL += Chr(10) + "	@cGrupo varchar (2),"
cSQL += Chr(10) + "	@cPRFilial varchar (12)"

//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
Endif
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "as"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + "	declare @cED_FILIAL varchar(2)"
cSQL += Chr(10) + "	declare @nRecno  nvarchar(20)"
cSQL += Chr(10) + "	declare @nRecnoSE5  int"
cSQL += Chr(10) + "	declare @cTablSE1 varchar(6)"
cSQL += Chr(10) + "	declare @cTablSE5 varchar(6)"
cSQL += Chr(10) + "	declare @cTablSA6 varchar(6)"
cSQL += Chr(10) + "	declare @cTablSED varchar(6)"
cSQL += Chr(10) + "	declare @cmd nvarchar(MAX)"
cSQL += Chr(10) + "	declare @cSeqSE5 nvarchar(2)"
cSQL += Chr(10) + "	declare @cE1_OK varchar(2)"
cSQL += Chr(10) + "	declare @cE1_LOTE varchar(4)"
cSQL += Chr(10) + "	declare @cE1_TIPOLIQ varchar(3)"
cSQL += Chr(10) + "	declare @nValor float"
cSQL += Chr(10) + "	declare @cTpDoc varchar(2)"
cSQL += Chr(10) + "	declare @cHistMov varchar(255)"
cSQL += Chr(10) + "	declare @cE5_RECPAG varchar(1)"
cSQL += Chr(10) + "	declare @cE5_BANCO varchar(3)"
cSQL += Chr(10) + "	declare @cE5_AGENCIA varchar(5)"
cSQL += Chr(10) + "	declare @cE5_CONTA varchar(10)"
cSQL += Chr(10) + "	declare @cE5_LOTE varchar(4)"
cSQL += Chr(10) + "	declare @cE5_ARQCNAB varchar(12)"
cSQL += Chr(10) + "	declare @cE5_CNABOC varchar(2)"
cSQL += Chr(10) + "	declare @cFILIALSA6 varchar(2)"
cSQL += Chr(10) + "	declare @XML	 XML"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	--variáveis para tratamento de log exclusivo para Triggers"
cSQL += Chr(10) + "	declare @user	 nvarchar(55)"
cSQL += Chr(10) + "	declare @dtproc	 varchar(10)"
cSQL += Chr(10) + "	declare @hrproc	 varchar(8)"
cSQL += Chr(10) + "	declare @objname varchar(100)"
cSQL += Chr(10) + "	declare @error	 int"
cSQL += Chr(10) + "	declare @cChave  nvarchar(15)"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "	if @cGrupo  IS NOT NULL"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			set @cEmpresa = @cGrupo"
cSQL += Chr(10) + "			set @cE1_FILIAL = @cPRFilial"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "	--Define o codigo da empresa"
cSQL += Chr(10) + "	if len(rtrim(ltrim(@cEmpresa))) = 1"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			set @cEmpresa = '0' + rtrim(ltrim(@cEmpresa))"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	--Compoe o nome da tabela SE1"
cSQL += Chr(10) + "	set @cTablSE1 = 'SE1'+@cEmpresa+'0'"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	--Compoe o nome da tabela SE5"
cSQL += Chr(10) + "	set @cTablSE5 = 'SE5'+@cEmpresa+'0'"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	--Compoe o nome da tabela SA6"
cSQL += Chr(10) + "	set @cTablSA6 = 'SA6'+@cEmpresa+'0'"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	--Compoe o nome da tabela SA6"
cSQL += Chr(10) + "	set @cTablSED = 'SED'+@cEmpresa+'0'"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	--Tratamento de Log"
cSQL += Chr(10) + "	set @user		= 'RM'"
cSQL += Chr(10) + "	set @dtproc		= Convert(varchar(10), getdate(), 103)"
cSQL += Chr(10) + "	set @hrproc		= Convert(varchar(8), getdate(), 108)"
cSQL += Chr(10) + "	set @objname    = 'Processamento efetuado pela rotina '+Object_Name(@@procid)"
cSQL += Chr(10) + "	set @error		= 0"
cSQL += Chr(10) + "	set @cChave		= ltrim(rtrim(convert(varchar(15),@nID)))"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	/* Verifica se a tabela existe */"
cSQL += Chr(10) + "	if (SELECT count(name) FROM sysobjects WHERE name = @cTablSE1) > 0"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			--Busca a filial correta (compartilhada ou exclusiva)"
cSQL += Chr(10) + "			if (@cOperacao = 'I') or (@cOperacao = 'U') --Inclusao ou Alteracao"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					EXEC dbo.pr_INT_XFILIAL	@cEmpresa, 'SE1', @cE1_FILIAL, @cE1_FILIAL OUTPUT"
cSQL += Chr(10) + "					EXEC dbo.pr_INT_XFILIAL	@cEmpresa, 'SED', @cE1_FILIAL, @cED_FILIAL OUTPUT"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			--Altera o Historico para gravar em maiusculo"
cSQL += Chr(10) + "			set @cE1_HIST = UPPER(@cE1_HIST)"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			if (@cOperacao = 'I') --Inclusao"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "				"
cSQL += Chr(10) + "					/* Antes de inserir verifica se ainda nao existe o registro */"
cSQL += Chr(10) + "					/* Para isso cria uma pivot_table e grava na mesma */"
cSQL += Chr(10) + "					set @cmd = 'select count(E1_NUM) as qtd from '+@cTablSE1+' where E1_FILIAL = '''+@cE1_FILIAL+''' and E1_PREFIXO = '''+@cE1_PREFIXO+''' and E1_NUM = '''+@cE1_NUM+''' and E1_PARCELA = '''+@cE1_PARCELA+''' and E1_TIPO = '''+@cE1_TIPO+''' and D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "					if object_id('tempdb..#tb_tempCR') is not null"
cSQL += Chr(10) + "						begin"
cSQL += Chr(10) + "							drop table #tb_tempCR"
cSQL += Chr(10) + "						end"
cSQL += Chr(10) + "					create table #tb_tempCR (qtd int)"
cSQL += Chr(10) + "					insert #tb_tempCR execute(@cmd)"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se ainda nao existe o registro na tabela SE1"
cSQL += Chr(10) + "					if (select * from #tb_tempCR)  = 0 "
cSQL += Chr(10) + "						begin"
cSQL += Chr(10) + "							--Seta a situacao do titulo para (0=Em Carteira)"
cSQL += Chr(10) + "							set @cE1_SITUACA = '0' --0=Em Carteira"
cSQL += Chr(10) + "							"
cSQL += Chr(10) + "				           	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "							/*³Insere o novo titulo na tabela SE1   	*/"
cSQL += Chr(10) + "							/*³Monta o XML utilizado na proc pr_GrvXML	*/"
cSQL += Chr(10) + "							/* Layout:									*/"
cSQL += Chr(10) + "							/*	<Table>									*/"
cSQL += Chr(10) + "							/*		<Fields>							*/"
cSQL += Chr(10) + "							/*			<FieldName>E1_VALOR</FieldName>	*/"
cSQL += Chr(10) + "							/*			<TypeVar>N</TypeVar>			*/"
cSQL += Chr(10) + "							/*			<Content>150.36</Content>		*/"
cSQL += Chr(10) + "							/*		</Fields>							*/"
cSQL += Chr(10) + "							/*		<Fields>							*/"
cSQL += Chr(10) + "							/*			<FieldName>E1_NOMCLI</FieldName>*/"
cSQL += Chr(10) + "							/*			<TypeVar>C</TypeVar>			*/"
cSQL += Chr(10) + "							/*			<Content>Tia Silvana</Content>	*/"
cSQL += Chr(10) + "							/*		</Fields>							*/"
cSQL += Chr(10) + "							/*	 </Table>								*/"
cSQL += Chr(10) + "							/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "							SET @cmd = '<Table>'"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_FILIAL'		,'C'	,@cE1_FILIAL		,@cmd OUTPUT "
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_PREFIXO'	,'C'	,@cE1_PREFIXO		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_NUM'		,'C'	,@cE1_NUM			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_NRDOC'		,'C'	,@cE1_NRDOC			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_IDLAN'		,'N'	,@nE1_IDLAN			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_PARCELA'	,'C'	,@cE1_PARCELA		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_TIPO'		,'C'	,@cE1_TIPO			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_NATUREZ'	,'C'	,@cE1_NATUREZ		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_CLIENTE'	,'C'	,@cE1_CLIENTE		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_LOJA'		,'C'	,@cE1_LOJA			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_NOMCLI'		,'C'	,@cE1_NOMCLI		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_EMISSAO'	,'C'	,@cE1_EMISSAO		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_VENCTO'		,'C'	,@cE1_VENCTO		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_VENCREA'	,'C'	,@cE1_VENCREA		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_VALOR'		,'N'	,@nE1_VALOR			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_BAIXA'		,'C'	,@cE1_BAIXA			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_HIST'		,'C'	,@cE1_HIST			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_CCD'		,'C'	,@cE1_CCD			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_SITUACA'	,'C'	,@cE1_SITUACA		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_SALDO'		,'N'	,@nE1_SALDO			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_DECRESC'	,'N'	,@nE1_DECRESC		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_SDDECRE'	,'N'	,@nE1_DECRESC		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_MULTA'		,'N'	,@nE1_MULTA			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_MULTDIA'	,'N'	,@nE1_MULTDIA		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_JUROS'		,'N'	,@nE1_JUROS			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_VALLIQ'		,'N'	,@nE1_VALLIQ		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_VENCORI'	,'C'	,@cE1_VENCORI		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_VALJUR'		,'N'	,@nE1_VALJUR		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_PORCJUR'	,'N'	,@nE1_PORCJUR		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_MOEDA'		,'N'	,@nE1_MOEDA			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_VLCRUZ'		,'N'	,@nE1_VLCRUZ		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_STATUS'		,'C'	,@cE1_STATUS		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_ORIGEM'		,'C'	,@cE1_ORIGEM		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_NUMRA'		,'C'	,@cE1_NUMRA			,@cmd OUTPUT"							
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_VLBOLSA'	,'N'	,@nE1_VLBOLSA		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_IDAPLIC'	,'N'	,@nE1_IDAPLIC		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_VLMULTA'	,'N'	,@nE1_VLMULTA		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_ITEMD'		,'C'	,@cE1_ITEMD			,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_CLVLDB'		,'C'	,@cE1_CLVLDB		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_VLBOLP'		,'N'	,@nE1_VLBOLP		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_PORTADO'	,'C'	,@cE1_PORTADO		,@cmd OUTPUT"							
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_AGEDEP'		,'C'	,@cE1_AGEDEP		,@cmd OUTPUT"							
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_CONTA'		,'C'	,@cE1_CONTA			,@cmd OUTPUT"							
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_NUMBCO'		,'C'	,@cE1_NUMBCO		,@cmd OUTPUT"							
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_SERVICO'	,'C'	,@cE1_SERVICO		,@cmd OUTPUT"							
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_IDBOLET'	,'N'	,@nE1_IDBOLET		,@cmd OUTPUT"							
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_NUMINSC'	,'N'	,@nE1_NUMINSC		,@cmd OUTPUT"							
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_PROCEL'		,'N'	,@nE1_PROCEL		,@cmd OUTPUT"
cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_EMIS1'		,'C'	,@cE1_EMISSAO		,@cmd OUTPUT"
If ClsVersion("TIT_VALORFIES")
	cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_VLFIES'		,'N'	,@nE1_VLFIES		,@cmd OUTPUT"
EndIf
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_TURMA'		,'C'	,@cE1_TURMA			,@cmd OUTPUT"
EndIf	
If ClsVersion("TIT_PRODUTO")
	cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_PRODUTO'	,'C'	,@cE1_PRODUTO		,@cmd OUTPUT"
EndIf	
If ClsVersion("TIT_NENSINO")
	cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_NIVENS'		,'N'	,@nE1_NIVENS		,@cmd OUTPUT"
EndIf
If ClsVersion("TIT_PLNPAG")	
	cSQL += Chr(10) + "							EXEC dbo.pr_AddNode 'E1_PLNPAG'		,'C'	,@cE1_PLNPAG		,@cmd OUTPUT"
EndIf
cSQL += Chr(10) + "							SET @cmd = @cmd +'</Table>'"
cSQL += Chr(10) + "							SET @XML = CONVERT(XML,@cmd)"
cSQL += Chr(10) + "							EXEC dbo.pr_GrvXML @cTablSE1, 'I', @XML"
cSQL += Chr(10) + ""
cSQL += Chr(10) + "							/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "							/*³Verifica se nao houve erros		   	*/"
cSQL += Chr(10) + "							/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "							SELECT @error = @@error"
cSQL += Chr(10) + "							IF( @error = 0 )"
cSQL += Chr(10) + "								BEGIN"
cSQL += Chr(10) + "									/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "									--Atualiza o Status da tabela INT_TITULO para 2=Processado"
cSQL += Chr(10) + "									/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "									UPDATE dbo.INT_TITULO SET TIT_STATUSIMPORT = '2' WHERE TIT_ID = @nID"
cSQL += Chr(10) + "									"
If cPaisLoc == "BRA"  // O tratamento de impostos não foi contemplado "PTG" e "COL"
	cSQL += Chr(10) + "									/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
	cSQL += Chr(10) + "									/*Cria os titulos de impostos									*/"
	cSQL += Chr(10) + "									/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
	cSQL += Chr(10) + "									EXEC dbo.pr_CreateTaxes @cEmpresa, @cED_FILIAL, @XML"
	cSQL += Chr(10) + "									"
EndIf
cSQL += Chr(10) + "									/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "									--Atualiza os saldos de credito na SA1							*/"
cSQL += Chr(10) + "									/*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/"
cSQL += Chr(10) + "									IF @cE1_STATUS <> 'B'"
cSQL += Chr(10) + "										BEGIN"
cSQL += Chr(10) + "											EXEC dbo.pr_ContabCredito @cEmpresa, @cE1_FILIAL, @cE1_CLIENTE"
cSQL += Chr(10) + "										END"
cSQL += Chr(10) + "								END"
cSQL += Chr(10) + "						end"
cSQL += Chr(10) + "					else"
cSQL += Chr(10) + "						begin"
cSQL += Chr(10) + "						-- Atualiza o registro da tabela INT_TITULO, informando a inconsistência existente"
cSQL += Chr(10) + "						update dbo.INT_TITULO set TIT_STATUSIMPORT = '3', TIT_OBSIMPORT = 'Registro ja existente na tabela '+@cTablSE1+'. Não é permitido incluir registro duplicado.'"
cSQL += Chr(10) + "							where TIT_ID = @nID"
cSQL += Chr(10) + "						end"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			else if (@cOperacao = 'U') --Alteracao"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					/* Efetua a Alteracao */"
cSQL += Chr(10) + "					set @cmd = 'update ' + @cTablSE1 + ' set'"
cSQL += Chr(10) + "					set @cmd = @cmd + ' E1_FILIAL = '''+@cE1_FILIAL+''', E1_PREFIXO = '''+@cE1_PREFIXO+''', E1_NUM = '''+@cE1_NUM+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_NRDOC = '''+@cE1_NRDOC+''', E1_IDLAN = '+convert(varchar,@nE1_IDLAN)+''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_PARCELA = '''+@cE1_PARCELA+''', E1_TIPO = '''+@cE1_TIPO+''', E1_NATUREZ = '''+@cE1_NATUREZ+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_CLIENTE = '''+@cE1_CLIENTE+''', E1_LOJA = '''+@cE1_LOJA+''', E1_NOMCLI = '''+@cE1_NOMCLI+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_EMISSAO = '''+@cE1_EMISSAO+''', E1_VENCTO = '''+@cE1_VENCTO+''', E1_VENCREA = '''+@cE1_VENCREA+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_VALOR = '+convert(varchar,@nE1_VALOR)+', E1_BAIXA = '''+@cE1_BAIXA+''', E1_HIST = '''+@cE1_HIST+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_CCD = '''+@cE1_CCD+''', E1_SALDO = '+convert(varchar,@nE1_SALDO)+''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_DECRESC = '+convert(varchar,@nE1_DECRESC)+ ', E1_SDDECRE = '+convert(varchar,@nE1_DECRESC)+', E1_MULTA = '+convert(varchar,@nE1_MULTA)+''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_MULTDIA = '+convert(varchar,@nE1_MULTDIA)+', E1_JUROS = '+convert(varchar,@nE1_JUROS)+''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_VALLIQ = '+convert(varchar,@nE1_VALLIQ)+', E1_VENCORI = '''+@cE1_VENCORI+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_VALJUR = '+convert(varchar,@nE1_VALJUR)+', E1_PORCJUR = '+convert(varchar,@nE1_PORCJUR)+''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_MOEDA = '+convert(varchar,@nE1_MOEDA)+', E1_VLCRUZ = '+convert(varchar,@nE1_VLCRUZ)+''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_STATUS = '''+@cE1_STATUS+''', E1_ORIGEM = '''+@cE1_ORIGEM+''', E1_NUMRA = '''+@cE1_NUMRA+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_VLBOLSA = '+convert(varchar,@nE1_VLBOLSA)+', E1_IDAPLIC = '+convert(varchar,@nE1_IDAPLIC)+''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_VLMULTA = '+convert(varchar,@nE1_VLMULTA)+', E1_ITEMD = '''+@cE1_ITEMD+''', E1_CLVLDB = '''+@cE1_CLVLDB+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_VLBOLP = '+convert(varchar,@nE1_VLBOLP)"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_PORTADO = '''+@cE1_PORTADO+''', E1_AGEDEP = '''+@cE1_AGEDEP+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_CONTA = '''+@cE1_CONTA+''', E1_NUMBCO = '''+@cE1_NUMBCO+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_SERVICO = '''+@cE1_SERVICO+''', E1_IDBOLET = '+convert(varchar,@nE1_IDBOLET)"
cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_NUMINSC = '+convert(varchar,@nE1_NUMINSC)+', E1_PROCEL = '+convert(varchar,@nE1_PROCEL)"
If ClsVersion("TIT_VALORFIES")
	cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_VLFIES = ' + convert(varchar,@nE1_VLFIES)"
EndIf
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_TURMA = '''+@cE1_TURMA+''''" 
EndIf
If ClsVersion("TIT_PRODUTO")
	cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_PRODUTO = '''+@cE1_PRODUTO+''''"
EndIf
If ClsVersion("TIT_NENSINO")
	cSQL += Chr(10) + "					set @cmd = @cmd + ',E1_NIVENS = ' + convert(varchar,@nE1_NIVENS) "
EndIF 
If ClsVersion("TIT_PLNPAG")
	cSQL += Chr(10) + "					set @cmd = @cmd + ', E1_PLNPAG = '''+@cE1_PLNPAG+''''"
EndIf
cSQL += Chr(10) + "					set @cmd = @cmd + ' where E1_FILIAL = '''+@cE1_FILIAL+''' and E1_PREFIXO = '''+@cE1_PREFIXO+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ' and E1_NUM = '''+@cE1_NUM+''' and E1_PARCELA = '''+@cE1_PARCELA+''''"
cSQL += Chr(10) + "					set @cmd = @cmd + ' and E1_TIPO = '''+@cE1_TIPO+''' and D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "					begin transaction"
cSQL += Chr(10) + "						EXEC dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "					commit"
cSQL += Chr(10) + "					set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "					EXEC( @cmd )"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					select @error = @@error"
cSQL += Chr(10) + "					if( @error = 0 )"
cSQL += Chr(10) + "						begin"
cSQL += Chr(10) + "							--Atualiza o Status da tabela INT_TITULO para 2=Processado"
cSQL += Chr(10) + "							update dbo.INT_TITULO set TIT_STATUSIMPORT = '2' where TIT_ID = @nID"
cSQL += Chr(10) + "							--Atualiza os saldos de credito na SA1"
cSQL += Chr(10) + "							if @cE1_STATUS <> 'B'"
cSQL += Chr(10) + "								begin"
cSQL += Chr(10) + "									EXEC dbo.pr_ContabCredito @cEmpresa, @cE1_FILIAL, @cE1_CLIENTE"
cSQL += Chr(10) + "								end"
cSQL += Chr(10) + "						end"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			else if (@cOperacao = 'D') --Exclusao (Apenas para titulos de Processo Seletivo)"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					/* Efetua a Exclusao Lógica */"
cSQL += Chr(10) + "					set @cmd = 'update ' + @cTablSE1 + ' set D_E_L_E_T_ = ''*'', R_E_C_D_E_L_ = R_E_C_N_O_'"
cSQL += Chr(10) + "					set @cmd = @cmd + ' where E1_IDLAN = '+convert(varchar,@nE1_IDLAN)"
cSQL += Chr(10) + "					begin transaction"
cSQL += Chr(10) + "						EXEC dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "					commit"
cSQL += Chr(10) + "					set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "					EXEC( @cmd )"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					select @error = @@error"
cSQL += Chr(10) + "					if( @error = 0 )"
cSQL += Chr(10) + "						begin"
cSQL += Chr(10) + "							--Atualiza o Status da tabela INT_TITULO para 2=Processado"
cSQL += Chr(10) + "							update dbo.INT_TITULO set TIT_STATUSIMPORT = '2' where TIT_ID = @nID"
cSQL += Chr(10) + "						end"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			else if (@cOperacao = 'C') --Cancelamento do titulo atraves do Classis"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					set @cE1_OK = ' '"
cSQL += Chr(10) + "					set @cE1_LOTE = ' '"
cSQL += Chr(10) + "					set @cE1_TIPOLIQ = ' '"
cSQL += Chr(10) + "					set @cE1_NUMBCO = ' '"
cSQL += Chr(10) + "					set @cE1_STATUS = 'B' --B=Baixado"
cSQL += Chr(10) + "					set @cE5_BANCO = ' '"
cSQL += Chr(10) + "					set @cE5_AGENCIA = ' '"
cSQL += Chr(10) + "					set @cE5_CONTA = ' '"
cSQL += Chr(10) + "					set @cE5_AGENCIA = ' '"
cSQL += Chr(10) + "					set @cE5_LOTE = ' '"
cSQL += Chr(10) + "					set @cE5_ARQCNAB = ' '"
cSQL += Chr(10) + "					set @cE5_CNABOC = ' '"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					-- Preenche com espacos em branco no final da variavel de acordo com o tamanho do campo"
cSQL += Chr(10) + "					set @cE1_FILIAL =  (select dbo.padr('E1_FILIAL', @cE1_FILIAL, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE1_PREFIXO =  (select dbo.padr('E1_PREFIXO', @cE1_PREFIXO, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE1_NUM =  (select dbo.padr('E1_NUM', @cE1_NUM, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE1_PARCELA =  (select dbo.padr('E1_PARCELA', @cE1_PARCELA, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE1_TIPO =  (select dbo.padr('E1_TIPO', @cE1_TIPO, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE1_CLIENTE =  (select dbo.padr('E1_CLIENTE', @cE1_CLIENTE, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE1_LOJA =  (select dbo.padr('E1_LOJA', @cE1_LOJA, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE1_OK = (select dbo.padr('E1_OK', @cE1_OK, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE1_LOTE = (select dbo.padr('E1_LOTE', @cE1_LOTE, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE1_TIPOLIQ = (select dbo.padr('E1_TIPOLIQ', @cE1_TIPOLIQ, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE1_NUMBCO = (select dbo.padr('E1_NUMBCO', @cE1_NUMBCO, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE1_HIST = (select dbo.padr('E1_HIST', @cE1_HIST, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE1_NATUREZ = (select dbo.padr('E1_NATUREZ', @cE1_NATUREZ, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE1_NOMCLI =  (select dbo.padr('E1_NOMCLI', @cE1_NOMCLI, NULL, @cTablSE1))"
cSQL += Chr(10) + "					set @cE5_BANCO = (select dbo.padr('E5_BANCO', @cE5_BANCO, NULL, @cTablSE5))"
cSQL += Chr(10) + "					set @cE5_AGENCIA = (select dbo.padr('E5_AGENCIA', @cE5_AGENCIA, NULL, @cTablSE5))"
cSQL += Chr(10) + "					set @cE5_CONTA = (select dbo.padr('E5_CONTA', @cE5_CONTA, NULL, @cTablSE5))"
cSQL += Chr(10) + "					set @cE5_LOTE = (select dbo.padr('E5_LOTE', @cE5_LOTE, NULL, @cTablSE5))"
cSQL += Chr(10) + "					set @cE5_ARQCNAB = (select dbo.padr('E5_ARQCNAB', @cE5_ARQCNAB, NULL, @cTablSE5))"
cSQL += Chr(10) + "					set @cE5_CNABOC = (select dbo.padr('E5_CNABOC', @cE5_CNABOC, NULL, @cTablSE5))"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo E1_HIST e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					EXEC dbo.pr_INT_Aspas @cE1_HIST OUTPUT"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					--Verifica se existe apostrofo no campo E1_NOMCLI e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "					EXEC dbo.pr_INT_Aspas @cE1_NOMCLI OUTPUT"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					begin transaction"
cSQL += Chr(10) + "						--Atualiza a tabela SE1 baixando o titulo por DACAO"
cSQL += Chr(10) + "						set @cmd = 'update ' + @cTablSE1"
cSQL += Chr(10) + "						set @cmd = @cmd + ' set E1_OK = '''+@cE1_OK+''', E1_BAIXA = '''+@cE1_BAIXA+''', E1_LOTE = '''+@cE1_LOTE+''', '"
cSQL += Chr(10) + "						set @cmd = @cmd + ' E1_MOVIMEN = '''+@cE1_EMISSAO+''', E1_DESCONT = '+convert(varchar,@nE1_VALOR)+', '"
cSQL += Chr(10) + "						set @cmd = @cmd + ' E1_MULTA = ''0'', E1_JUROS = ''0'', E1_CORREC = ''0'', '"
cSQL += Chr(10) + "						set @cmd = @cmd + ' E1_VALLIQ = ''0'', E1_SALDO = ''0'', E1_STATUS = '''+@cE1_STATUS+''', '"
cSQL += Chr(10) + "						set @cmd = @cmd + ' E1_NUMBCO = '''+@cE1_NUMBCO+''', E1_TIPOLIQ = '''+@cE1_TIPOLIQ+''''"
cSQL += Chr(10) + "						set @cmd = @cmd + ' where E1_FILIAL = '''+@cE1_FILIAL+''' and E1_PREFIXO = '''+@cE1_PREFIXO+''' and E1_NUM = '''+@cE1_NUM+''' and E1_PARCELA = '''+@cE1_PARCELA+''' and E1_TIPO = '''+@cE1_TIPO+''' and D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "						begin transaction"
cSQL += Chr(10) + "							EXEC dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "						commit"
cSQL += Chr(10) + "						set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "						EXEC( @cmd )"
cSQL += Chr(10) + "						"
cSQL += Chr(10) + "						select @error = @@error"
cSQL += Chr(10) + "						if( @error = 0 )"
cSQL += Chr(10) + "							begin"
cSQL += Chr(10) + "								begin transaction"
cSQL += Chr(10) + "									EXEC dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'D'"
cSQL += Chr(10) + "								commit"
cSQL += Chr(10) + "							end"
cSQL += Chr(10) + "						"
cSQL += Chr(10) + "						--Busca a Proxima sequencia de baixa"
cSQL += Chr(10) + "						set @cmd = '(select @cSeqSE5 = (isnull(MAX(E5_SEQ),0)) from '+@cTablSE5"
cSQL += Chr(10) + "						set @cmd = @cmd + ' where E5_FILIAL = '''+@cE1_FILIAL+''' and E5_PREFIXO = '''+@cE1_PREFIXO+''' and E5_NUMERO = '''+@cE1_NUM+''''"
cSQL += Chr(10) + "						set @cmd = @cmd + '  and E5_PARCELA = '''+@cE1_PARCELA+''' and E5_TIPO = '''+@cE1_TIPO+''' and E5_CLIFOR = '''+@cE1_CLIENTE+''''"
cSQL += Chr(10) + "						set @cmd = @cmd + '  and E5_LOJA = '''+@cE1_LOJA+''' and E5_TIPODOC IN (''CP'',''BA'',''VL'',''V2'',''LJ'') AND D_E_L_E_T_ = '' '') '"
cSQL += Chr(10) + "						EXEC sp_executesql @cmd,N'@cSeqSE5 nvarchar OUTPUT',@cSeqSE5 OUTPUT"
cSQL += Chr(10) + "						set @cSeqSE5 = @cSeqSE5 + 1"
cSQL += Chr(10) + "						if ltrim(rtrim(@cSeqSE5)) = 1"
cSQL += Chr(10) + "							begin"
cSQL += Chr(10) + "								set @cSeqSE5 = '0'+@cSeqSE5"
cSQL += Chr(10) + "							end"
cSQL += Chr(10) + "						
cSQL += Chr(10) + "						--Gera registros na tabela SE5"
cSQL += Chr(10) + "						set @nValor   = @nE1_VALOR"
cSQL += Chr(10) + "						set @cHistMov = 'Desconto s/Receb.Titulo'"
cSQL += Chr(10) + "						"
cSQL += Chr(10) + "						if @cE1_SITUACA IN ('2','7')"
cSQL += Chr(10) + "							begin"
cSQL += Chr(10) + "								set @cTpDoc = 'D2'"
cSQL += Chr(10) + "							end"
cSQL += Chr(10) + "						else"
cSQL += Chr(10) + "							begin"
cSQL += Chr(10) + "								set @cTpDoc = 'DC'"
cSQL += Chr(10) + "							end"
cSQL += Chr(10) + "						"
cSQL += Chr(10) + "						if @cE1_TIPO NOT IN ('RA ','NCC')"
cSQL += Chr(10) + "							begin"
cSQL += Chr(10) + "								set @cE5_RECPAG = 'R'"
cSQL += Chr(10) + "							end"
cSQL += Chr(10) + "						else"
cSQL += Chr(10) + "							begin"
cSQL += Chr(10) + "								set @cE5_RECPAG = 'P'"
cSQL += Chr(10) + "							end"
cSQL += Chr(10) + "						"
cSQL += Chr(10) + "						/* Busca o proximo recno disponivel da SE5 */"
cSQL += Chr(10) + "						set @cmd = 'select @nRecnoSE5 = isnull(max(R_E_C_N_O_), 0) from '+@cTablSE5"
cSQL += Chr(10) + "						EXEC sp_executesql @cmd,N'@nRecnoSE5 int OUTPUT',@nRecnoSE5 OUTPUT"
cSQL += Chr(10) + "						set @nRecnoSE5 = @nRecnoSE5+1"
cSQL += Chr(10) + "						"
cSQL += Chr(10) + "						/* Verifica se o recno esta disponivel */"
cSQL += Chr(10) + "						EXEC dbo.pr_TopConnVerif @nRecnoSE5 OUTPUT, @cTablSE5"
cSQL += Chr(10) + "						"
cSQL += Chr(10) + "						set @cmd = 'INSERT INTO ' + @cTablSE5"
cSQL += Chr(10) + "						set @cmd = @cmd + '(E5_FILIAL,E5_FILORIG,E5_BANCO,E5_AGENCIA,E5_CONTA,E5_DATA,E5_VALOR,E5_NATUREZ,E5_RECPAG,E5_LA,E5_TIPODOC,'"
cSQL += Chr(10) + "						set @cmd = @cmd + 'E5_HISTOR,E5_LOTE,E5_PREFIXO,E5_NUMERO,E5_PARCELA,E5_TIPO,E5_SEQ,E5_CLIENTE,E5_CLIFOR,E5_LOJA,'"
cSQL += Chr(10) + "						set @cmd = @cmd + 'E5_BENEF,E5_DTDIGIT,E5_MOTBX,E5_DTDISPO,E5_ARQCNAB,E5_CNABOC,R_E_C_N_O_)'"
cSQL += Chr(10) + "						set @cmd = @cmd + ' VALUES '"
cSQL += Chr(10) + "						set @cmd = @cmd + '('''+@cE1_FILIAL+''','''+@cE1_FILIAL+''','''+@cE5_BANCO+''','''+@cE5_AGENCIA+''','''+@cE5_CONTA+''', '''+@cE1_BAIXA+''','"
cSQL += Chr(10) + "						set @cmd = @cmd + convert(varchar,@nValor)+','''+@cE1_NATUREZ+''','''+@cE5_RECPAG+''',''N'','''+@cTpDoc+''','''+@cHistMov+''','"
cSQL += Chr(10) + "						set @cmd = @cmd + ''''+@cE5_LOTE+''','''+@cE1_PREFIXO+''','''+@cE1_NUM+''','''+@cE1_PARCELA+''','''+@cE1_TIPO+''','"
cSQL += Chr(10) + "						set @cmd = @cmd + ''''+@cSeqSE5+''','''+@cE1_CLIENTE+''','''+@cE1_CLIENTE+''','''+@cE1_LOJA+''','''+@cE1_NOMCLI+''','"
cSQL += Chr(10) + "						set @cmd = @cmd + ''''+Convert(varchar, getdate(), 112)+''',''CCL'','''+@cE1_EMISSAO+''','''+@cE5_ARQCNAB+''','''+@cE5_CNABOC+''', '+convert(varchar,@nRecnoSE5)+')'"
cSQL += Chr(10) + "						begin transaction"
cSQL += Chr(10) + "							EXEC dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "						commit"
cSQL += Chr(10) + "						set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "						EXEC( @cmd )"
cSQL += Chr(10) + "						select @error = @@error"
cSQL += Chr(10) + "						if( @error = 0 )"
cSQL += Chr(10) + "							begin"
cSQL += Chr(10) + "								begin transaction"
cSQL += Chr(10) + "									EXEC dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'D'"
cSQL += Chr(10) + "								commit"
cSQL += Chr(10) + "							end"
cSQL += Chr(10) + "						"
cSQL += Chr(10) + "						set @nValor   = 0"
cSQL += Chr(10) + "						set @cHistMov = @cE1_HIST"
cSQL += Chr(10) + "						if @cE1_SITUACA IN ('2','7')"
cSQL += Chr(10) + "							begin"
cSQL += Chr(10) + "								set @cTpDoc = 'V2'"
cSQL += Chr(10) + "							end"
cSQL += Chr(10) + "						else"
cSQL += Chr(10) + "							begin"
cSQL += Chr(10) + "								set @cTpDoc = 'BA'"
cSQL += Chr(10) + "							end"
cSQL += Chr(10) + "						"
cSQL += Chr(10) + "						/* Busca o proximo recno disponivel da SE5 */"
cSQL += Chr(10) + "						set @cmd = 'select @nRecnoSE5 = isnull(max(R_E_C_N_O_), 0) from '+@cTablSE5"
cSQL += Chr(10) + "						EXEC sp_executesql @cmd,N'@nRecnoSE5 int OUTPUT',@nRecnoSE5 OUTPUT"
cSQL += Chr(10) + "						set @nRecnoSE5 = @nRecnoSE5+1"
cSQL += Chr(10) + "						"
cSQL += Chr(10) + "						set @cmd = 'INSERT INTO ' + @cTablSE5"
cSQL += Chr(10) + "						set @cmd = @cmd + '(E5_FILIAL,E5_FILORIG,E5_BANCO,E5_AGENCIA,E5_CONTA,E5_DATA,E5_VALOR,E5_NATUREZ,E5_RECPAG,E5_LA,E5_TIPODOC,'"
cSQL += Chr(10) + "						set @cmd = @cmd + 'E5_HISTOR,E5_LOTE,E5_PREFIXO,E5_NUMERO,E5_PARCELA,E5_TIPO,E5_SEQ,E5_CLIENTE,E5_CLIFOR,E5_LOJA,'"
cSQL += Chr(10) + "						set @cmd = @cmd + 'E5_BENEF,E5_DTDIGIT,E5_MOTBX,E5_DTDISPO,E5_ARQCNAB,E5_CNABOC,E5_VLJUROS,E5_VLMULTA,E5_VLDESCO,E5_VLCORRE,R_E_C_N_O_)'"
cSQL += Chr(10) + "						set @cmd = @cmd + ' VALUES '"
cSQL += Chr(10) + "						set @cmd = @cmd + '('''+@cE1_FILIAL+''','''+@cE1_FILIAL+''','''+@cE5_BANCO+''','''+@cE5_AGENCIA+''','''+@cE5_CONTA+''', '''+@cE1_BAIXA+''','"
cSQL += Chr(10) + "						set @cmd = @cmd + convert(varchar,@nValor)+','''+@cE1_NATUREZ+''','''+@cE5_RECPAG+''',''N'','''+@cTpDoc+''','''+@cHistMov+''','"
cSQL += Chr(10) + "						set @cmd = @cmd + ''''+@cE5_LOTE+''','''+@cE1_PREFIXO+''','''+@cE1_NUM+''','''+@cE1_PARCELA+''','''+@cE1_TIPO+''','"
cSQL += Chr(10) + "						set @cmd = @cmd + ''''+@cSeqSE5+''','''+@cE1_CLIENTE+''','''+@cE1_CLIENTE+''','''+@cE1_LOJA+''','''+@cE1_NOMCLI+''','"
cSQL += Chr(10) + "						set @cmd = @cmd + ''''+Convert(varchar, getdate(), 112)+''',''CCL'','''+@cE1_EMISSAO+''','''+@cE5_ARQCNAB+''','''+@cE5_CNABOC+''','"
cSQL += Chr(10) + "						set @cmd = @cmd + '0,0,'+convert(varchar,@nE1_VALOR)+',0,'+convert(varchar,@nRecnoSE5)+')'"
cSQL += Chr(10) + "						begin transaction"
cSQL += Chr(10) + "							EXEC dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "						commit"
cSQL += Chr(10) + "						set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "						EXEC( @cmd )"
cSQL += Chr(10) + "						"
cSQL += Chr(10) + "						select @error = @@error"
cSQL += Chr(10) + "						if( @error = 0 )"
cSQL += Chr(10) + "							begin"
cSQL += Chr(10) + "								begin transaction"
cSQL += Chr(10) + "									EXEC dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'D'"
cSQL += Chr(10) + "								commit"
cSQL += Chr(10) + "							end"
cSQL += Chr(10) + ""
cSQL += Chr(10) + "						select @error = @@error"
cSQL += Chr(10) + "						if( @error = 0 )"
cSQL += Chr(10) + "							begin"
cSQL += Chr(10) + "								--Atualiza o Status da tabela INT_TITULO para 2=Processado"
cSQL += Chr(10) + "								update dbo.INT_TITULO set TIT_STATUSIMPORT = '2' where TIT_ID = @nID"
cSQL += Chr(10) + "								--Atualiza os saldos de credito na SA1"
cSQL += Chr(10) + "								if @cE1_STATUS <> 'B'"
cSQL += Chr(10) + "									begin"
cSQL += Chr(10) + "										EXEC dbo.pr_ContabCredito @cEmpresa, @cE1_FILIAL, @cE1_CLIENTE"
cSQL += Chr(10) + "									end"
cSQL += Chr(10) + "							end"
cSQL += Chr(10) + "					commit"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			else"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					update dbo.INT_TITULO set TIT_STATUSIMPORT = '3', TIT_OBSIMPORT = 'Opcao desconhecida inserida no campo [TIT_PROCIMPORT]'"
cSQL += Chr(10) + "						where TIT_ID = @nID"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "	else"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			-- Atualiza o registro da tabela INT_TITULO, informando a inconsistência existente"
cSQL += Chr(10) + "			update dbo.INT_TITULO set TIT_STATUSIMPORT = '3', TIT_OBSIMPORT = 'A tabela ['+@cTablSE1+'] não existe. Verifique se a empresa informada no campo [TIT_COLIGADA] está correta.'"
cSQL += Chr(10) + "				where TIT_ID = @nID"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	--Transação de Log - gravação da tabela LOG_TRANSACTION"
cSQL += Chr(10) + "	begin transaction"
cSQL += Chr(10) + "		EXEC dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'D'"
cSQL += Chr(10) + "	commit"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "end"
cSQL += Chr(10) + ""
ClsSqlApply("PR_CONTASRECEBER",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_TiposDocumentos (Tipos de Documentos)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "	if exists (select name from sysobjects where name = N'pr_TiposDocumentos' and type = 'P') "
cSQL += Chr(10) + "	begin     "
cSQL += Chr(10) + "		drop procedure dbo.pr_TiposDocumentos"
cSQL += Chr(10) + "	end "
ClsSqlApply("PR_TIPOSDOCUMENTOS",cSQL,DROP)

cSQL := "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 19/05/2008"
cSQL += Chr(10) + "-- Description:	Efetua a manutencao (Inclusao, Alteracao, Exclusao) na tabela FTDO (Tipos de Documentos)"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "create procedure dbo.pr_TiposDocumentos"
cSQL += Chr(10) + "	@cOperacao	 varchar(1),"
cSQL += Chr(10) + "	@cEmpresa    varchar(2),"
cSQL += Chr(10) + "	@cFilial     varchar(2),"
cSQL += Chr(10) + "	@cCODTDOOld	 varchar(6),"
cSQL += Chr(10) + "	@cCODTDONew	 varchar(6),"
cSQL += Chr(10) + "	@cDescriOld	 varchar(40),"
cSQL += Chr(10) + "	@cDescriNew	 varchar(40),"
cSQL += Chr(10) + "	@nPAGREC	 int,"
cSQL += Chr(10) + "	@nEDEVOLUCAO int"
cSQL += Chr(10) + " "
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + "as"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "declare @cmd	nvarchar(1000)"
cSQL += Chr(10) + "declare @nQtd   int"
cSQL += Chr(10) + "declare @tableOrigem varchar(6)"
cSQL += Chr(10) + "--variáveis para tratamento de log exclusivo para Triggers"
cSQL += Chr(10) + "declare @user	 nvarchar(55)"
cSQL += Chr(10) + "declare @dtproc	 varchar(10)"
cSQL += Chr(10) + "declare @hrproc	 varchar(8)"
cSQL += Chr(10) + "declare @objname varchar(100)"
cSQL += Chr(10) + "declare @error	 int"
cSQL += Chr(10) + "declare @cChave  nvarchar(15)"
cSQL += Chr(10) + "declare @cWhere varchar(200)"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	set @nQtd = 0"
cSQL += Chr(10) + "	set @cCODTDOOld	= rtrim(@cCODTDOOld)"
cSQL += Chr(10) + "	set @cCODTDONew	= rtrim(@cCODTDONew)"
cSQL += Chr(10) + "	set @cDescriOld	= rtrim(@cDescriOld)"
cSQL += Chr(10) + "	set @cDescriNew	= rtrim(@cDescriNew)"
cSQL += Chr(10) + "	--tratamento de log"
cSQL += Chr(10) + "	set @user		= 'PROTHEUS'"
cSQL += Chr(10) + "	set @dtproc		= Convert(varchar(10), getdate(), 103)"
cSQL += Chr(10) + "	set @hrproc		= Convert(varchar(8), getdate(), 108)"
cSQL += Chr(10) + "	set @objname    = 'Processamento efetuado pela rotina '+Object_Name(@@procid)"
cSQL += Chr(10) + "	set @error		= 0"
cSQL += Chr(10) + "	set @cChave		= @cCODTDONew"
cSQL += Chr(10) + "	set @cmd        = ' '"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	if @cOperacao = 'I' --Efetua a Inclusao"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			/* Antes de efetuar a inclusao, verifica se o registro ja existe na tabela */"
cSQL += Chr(10) + "			set @cmd = 'select count(CODTDO) as qtd'"
cSQL += Chr(10) + "			set @cmd = @cmd + ' from " + PxCRetLink() + ".dbo.FTDO'"
cSQL += Chr(10) + "			set @cmd = @cmd + ' where CODCOLIGADA = '+convert(varchar,convert(int,@cEmpresa))+' and CODTDO = '''+@cCODTDONew+''''"
cSQL += Chr(10) + "			set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "			if object_id('tempdb..#tb_temp') is not null"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					drop table #tb_temp"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			/* criando a tabela temporária que vai armazenar o resultado da query */"
cSQL += Chr(10) + "			create table #tb_temp (qtd int)"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			/* inserindo o resultado na tabela temporária */"
cSQL += Chr(10) + "			insert #tb_temp execute(@cmd)"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			if (select qtd from #tb_temp) = 0 --Registro ainda nao existe, entao efetua a insercao "
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					set @cmd = 'insert into " + PxCRetLink() + ".dbo.FTDO'"
cSQL += Chr(10) + "					set @cmd = @cmd + ' (CODCOLIGADA, CODTDO, DESCRICAO, PAGREC, EDEVOLUCAO,GERANUMDOC)'"
cSQL += Chr(10) + "					set @cmd = @cmd + ' values ('+convert(varchar,convert(int,@cEmpresa))+','''+@cCODTDONew+''', '''+@cDescriNew+''', '+convert(varchar,@nPAGREC)+', '+convert(varchar,@nEDEVOLUCAO)+',0)'"
cSQL += Chr(10) + "					begin transaction"
cSQL += Chr(10) + "						exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "					commit"
cSQL += Chr(10) + "					set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "					exec (@cmd)"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					select @error = @@error"
cSQL += Chr(10) + "					if( @error <> 0 )"
cSQL += Chr(10) + "					begin"
cSQL += Chr(10) + "						goto Failure"
cSQL += Chr(10) + "					end"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "	else if @cOperacao = 'U' --Efetua a Alteracao"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + " 		"
cSQL += Chr(10) + "			if @cCODTDOOld != @cCODTDONew --Se alterou a CHAVE, verifica se o registro podera ser alterado"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					--Antes de alterar, verifica se pode ser alterado esse registro"
cSQL += Chr(10) + "					set @tableOrigem = 'SX5'+@cEmpresa+'0'"
cSQL += Chr(10) + "					set @cWhere = ' where CODCOLIGADA = '+@cEmpresa+' and CODTDO = '''+@cCODTDOOld+''''"
cSQL += Chr(10) + "				"
cSQL += Chr(10) + "					/* Faz a verificacao na tabela FLAN */"
cSQL += Chr(10) + "					set @cmd = 'select @nQtd = count(CODTDO)'"
cSQL += Chr(10) + "					set @cmd = @cmd + ' from " + PxCRetLink() + ".dbo.FLAN'"
cSQL += Chr(10) + "					set @cmd = @cmd + ' where CODCOLIGADA = '+convert(varchar,convert(int,@cEmpresa))+' and CODTDO = '''+@cCODTDOOld+''''"
cSQL += Chr(10) + "					set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "					exec sp_executesql @cmd,N'@nQtd int output',@nQtd output"
cSQL += Chr(10) + "					if @nQtd > 0"
cSQL += Chr(10) + "						begin"
cSQL += Chr(10) + "							execute dbo.pr_ReturnOperation @tableOrigem,'FLAN',@cCODTDOOld,'CODTDO','',1,'05', @cWhere, '2', 'U', @cCODTDONew, @cCODTDOOld, @cDescriOld"
cSQL += Chr(10) + "						end"
cSQL += Chr(10) + "					else"
cSQL += Chr(10) + "						/* Faz a verificacao na tabela SSERVICO */"
cSQL += Chr(10) + "						begin"
cSQL += Chr(10) + "							set @cmd = 'select @nQtd = count(CODTDO)'"
cSQL += Chr(10) + "							set @cmd = @cmd + ' from " + PxCRetLink() + ".dbo.SSERVICO'"
cSQL += Chr(10) + "							set @cmd = @cmd + ' where CODCOLIGADA = '+convert(varchar,convert(int,@cEmpresa))+' and CODTDO = '''+@cCODTDOOld+''''"
cSQL += Chr(10) + "							set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "							exec sp_executesql @cmd,N'@nQtd int output',@nQtd output"
cSQL += Chr(10) + "							if @nQtd > 0"
cSQL += Chr(10) + "								begin"
cSQL += Chr(10) + "									execute dbo.pr_ReturnOperation @tableOrigem,'SSERVICO',@cCODTDOOld,'CODTDO','',1,'05', @cWhere, '2', 'U', @cCODTDONew, @cCODTDOOld, @cDescriOld"
cSQL += Chr(10) + "								end"
cSQL += Chr(10) + "							else"
cSQL += Chr(10) + "								/* Faz a verificacao na tabela SPSPROCESSOSELETIVO */"
cSQL += Chr(10) + "								begin"
cSQL += Chr(10) + "									set @cmd = 'select @nQtd = count(CODTDO)'"
cSQL += Chr(10) + "									set @cmd = @cmd + ' from " + PxCRetLink() + ".dbo.SPSPROCESSOSELETIVO'"
cSQL += Chr(10) + "									set @cmd = @cmd + ' where CODCOLIGADA = '+convert(varchar,convert(int,@cEmpresa))+' and CODTDO = '''+@cCODTDOOld+''''"
cSQL += Chr(10) + "									set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "									exec sp_executesql @cmd,N'@nQtd int output',@nQtd output"
cSQL += Chr(10) + "									if @nQtd > 0"
cSQL += Chr(10) + "										begin"
cSQL += Chr(10) + "											execute dbo.pr_ReturnOperation @tableOrigem,'SPSPROCESSOSELETIVO',@cCODTDOOld,'CODTDO','',1,'05', @cWhere, '2', 'U', @cCODTDONew, @cCODTDOOld, @cDescriOld"
cSQL += Chr(10) + "										end"
cSQL += Chr(10) + "								end"
cSQL += Chr(10) + "						end"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + " 			"
cSQL += Chr(10) + "			if @nQtd = 0 --Pode Alterar"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					set @cmd = 'update " + PxCRetLink() + ".dbo.FTDO'"
cSQL += Chr(10) + "					set @cmd = @cmd  + ' set CODTDO = '''+@cCODTDONew+''', DESCRICAO = '''+@cDescriNew+''', PAGREC = '''+convert(varchar,@nPAGREC)+''', EDEVOLUCAO = '+convert(varchar,@nEDEVOLUCAO)"
cSQL += Chr(10) + "					set @cmd = @cmd  + ' where CODCOLIGADA = '+convert(varchar,convert(int,@cEmpresa))+' and CODTDO = '''+@cCODTDOOld+''''"
cSQL += Chr(10) + "					begin transaction"
cSQL += Chr(10) + "						exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "					commit "
cSQL += Chr(10) + "					set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "					exec (@cmd)"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					select @error = @@error "
cSQL += Chr(10) + "					if( @error <> 0 )"
cSQL += Chr(10) + "					begin"
cSQL += Chr(10) + "						goto Failure"
cSQL += Chr(10) + "					end	"
cSQL += Chr(10) + "				end "
cSQL += Chr(10) + "				"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "	else if @cOperacao = 'D' --Efetua a Exclusao"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			--Antes de excluir, verifica se pode ser excluido esse registro"
cSQL += Chr(10) + "			set @tableOrigem = 'SX5'+@cEmpresa+'0'"
cSQL += Chr(10) + "			set @cWhere = ' where CODCOLIGADA = '+@cEmpresa+' and CODTDO = '''+@cCODTDOOld+''''"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			/* Faz a verificacao na tabela FLAN */"
cSQL += Chr(10) + "			set @cmd = 'select @nQtd = count(CODTDO)'"
cSQL += Chr(10) + "			set @cmd = @cmd + ' from " + PxCRetLink() + ".dbo.FLAN'"
cSQL += Chr(10) + "			set @cmd = @cmd + ' where CODCOLIGADA = '+convert(varchar,convert(int,@cEmpresa))+' and CODTDO = '''+@cCODTDOOld+''''"
cSQL += Chr(10) + "			set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "			exec sp_executesql @cmd,N'@nQtd int output',@nQtd output"
cSQL += Chr(10) + "			if @nQtd > 0"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					execute dbo.pr_ReturnOperation @tableOrigem,'FLAN',@cCODTDOOld,'CODTDO','',1,'05', @cWhere, '2', 'D'"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			else"
cSQL += Chr(10) + "				/* Faz a verificacao na tabela SSERVICO */"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					set @cmd = 'select @nQtd = count(CODTDO)'"
cSQL += Chr(10) + "					set @cmd = @cmd + ' from " + PxCRetLink() + ".dbo.SSERVICO'"
cSQL += Chr(10) + "					set @cmd = @cmd + ' where CODCOLIGADA = '+convert(varchar,convert(int,@cEmpresa))+' and CODTDO = '''+@cCODTDOOld+''''"
cSQL += Chr(10) + "					set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "					exec sp_executesql @cmd,N'@nQtd int output',@nQtd output"
cSQL += Chr(10) + "					if @nQtd > 0"
cSQL += Chr(10) + "						begin"
cSQL += Chr(10) + "							execute dbo.pr_ReturnOperation @tableOrigem,'SSERVICO',@cCODTDOOld,'CODTDO','',1,'05', @cWhere, '2', 'D'"
cSQL += Chr(10) + "						end"
cSQL += Chr(10) + "					else"
cSQL += Chr(10) + "						/* Faz a verificacao na tabela SPSPROCESSOSELETIVO */"
cSQL += Chr(10) + "						begin"
cSQL += Chr(10) + "							set @cmd = 'select @nQtd = count(CODTDO)'"
cSQL += Chr(10) + "							set @cmd = @cmd + ' from " + PxCRetLink() + ".dbo.SPSPROCESSOSELETIVO'"
cSQL += Chr(10) + "							set @cmd = @cmd + ' where CODCOLIGADA = '+convert(varchar,convert(int,@cEmpresa))+' and CODTDO = '''+@cCODTDOOld+''''"
cSQL += Chr(10) + "							set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "							exec sp_executesql @cmd,N'@nQtd int output',@nQtd output"
cSQL += Chr(10) + "							if @nQtd > 0"
cSQL += Chr(10) + "								begin"
cSQL += Chr(10) + "									execute dbo.pr_ReturnOperation @tableOrigem,'SPSPROCESSOSELETIVO',@cCODTDOOld,'CODTDO','',1,'05', @cWhere, '2', 'D'"
cSQL += Chr(10) + "								end"
cSQL += Chr(10) + "						end"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			if @nQtd = 0 --Pode excluir"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					set @cmd = 'delete from " + PxCRetLink() + ".dbo.FTDO'"
cSQL += Chr(10) + "					set @cmd = @cmd  + ' where CODCOLIGADA = '+convert(varchar,convert(int,@cEmpresa))+' and CODTDO = '''+@cCODTDOOld+''''"
cSQL += Chr(10) + "					begin transaction"
cSQL += Chr(10) + "						exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "					commit"
cSQL += Chr(10) + "					set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "					exec (@cmd) --Executa a Exclusao"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					select @error = @@error"
cSQL += Chr(10) + "					if( @error <> 0 )"
cSQL += Chr(10) + "					begin"
cSQL += Chr(10) + "						goto Failure"
cSQL += Chr(10) + "					end"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "		"
cSQL += Chr(10) + "		if (@cOperacao = 'I') or (@nQtd = 0 and (@cOperacao = 'U' OR @cOperacao = 'D'))"
cSQL += Chr(10) + "			begin"
cSQL += Chr(10) + "				--Transação de Log - gravação da tabela LOG_TRANSACTION "
cSQL += Chr(10) + "				begin transaction"
cSQL += Chr(10) + "					exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'D'"
cSQL += Chr(10) + "				commit"
cSQL += Chr(10) + "			end"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "Failure:"
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + "	if( @error <> 0 )"
cSQL += Chr(10) + "	begin"
cSQL += Chr(10) + "		begin transaction"
cSQL += Chr(10) + "			exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'U'"
cSQL += Chr(10) + "		commit"
cSQL += Chr(10) + "	end"
cSQL += Chr(10) + "end"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "end"
ClsSqlApply("PR_TIPOSDOCUMENTOS",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_Titulacao (Titulacao)					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "	if exists (select name from sysobjects where name = N'pr_Titulacao' and type = 'P') "
cSQL += Chr(10) + "	begin     "
cSQL += Chr(10) + "		drop procedure dbo.pr_Titulacao"
cSQL += Chr(10) + "	end "
ClsSqlApply("PR_TITULACAO",cSQL,DROP)

cSQL := "create procedure dbo.pr_Titulacao"
cSQL += Chr(10) + "	@cOperacao	 varchar(1),"
cSQL += Chr(10) + "	@cEmpresa    varchar(2),"
cSQL += Chr(10) + "	@cFilial     varchar(2),"
cSQL += Chr(10) + "	@cTitulaOld	 varchar(6),"
cSQL += Chr(10) + "	@cTitulaNew	 varchar(6),"
cSQL += Chr(10) + "	@cDescriOld	 varchar(40),"
cSQL += Chr(10) + "	@cDescriNew	 varchar(40)"
cSQL += Chr(10) + " "
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + "as"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 19/05/2008"
cSQL += Chr(10) + "-- Description:	Efetua a manutencao (Inclusao, Alteracao, Exclusao) na tabela STITULACAO (Titulacao)"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + " "
cSQL += Chr(10) + "declare @cmd	nvarchar(1000)"
cSQL += Chr(10) + "declare @nQtd   int"
cSQL += Chr(10) + "declare @tableOrigem varchar(6)"
cSQL += Chr(10) + "declare @nCodTitula int"
cSQL += Chr(10) + "--variáveis para tratamento de log exclusivo para Triggers"
cSQL += Chr(10) + "declare @user	 nvarchar(55)"
cSQL += Chr(10) + "declare @dtproc	 varchar(10)"
cSQL += Chr(10) + "declare @hrproc	 varchar(8)"
cSQL += Chr(10) + "declare @objname varchar(100)"
cSQL += Chr(10) + "declare @error	 int"
cSQL += Chr(10) + "declare @cChave  nvarchar(15)"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	set @nQtd = 0"
cSQL += Chr(10) + "	set @cTitulaOld	= rtrim(@cTitulaOld)"
cSQL += Chr(10) + "	set @cTitulaNew	= rtrim(@cTitulaNew)"
cSQL += Chr(10) + "	set @cDescriOld	= rtrim(@cDescriOld)"
cSQL += Chr(10) + "	set @cDescriNew	= rtrim(@cDescriNew)"
cSQL += Chr(10) + "	set @nCodTitula = cast(@cTitulaNew as smallint)"
cSQL += Chr(10) + "	--tratamento de log"
cSQL += Chr(10) + "	set @user		= 'PROTHEUS'"
cSQL += Chr(10) + "	set @dtproc		= Convert(varchar(10), getdate(), 103)"
cSQL += Chr(10) + "	set @hrproc		= Convert(varchar(8), getdate(), 108)"
cSQL += Chr(10) + "	set @objname    = 'Processamento efetuado pela rotina '+Object_Name(@@procid)"
cSQL += Chr(10) + "	set @error		= 0"
cSQL += Chr(10) + "	set @cChave		= @cTitulaNew"
cSQL += Chr(10) + "	set @cmd        = ' '"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	--Se tamanho eh maior que 15 caracteres, entao trunca em 15 posicoes
cSQL += Chr(10) + "	If len(@cDescriNew) > 15
cSQL += Chr(10) + "		Begin
cSQL += Chr(10) + "			set @cDescriNew = substring(@cDescriNew,1,15)
cSQL += Chr(10) + "		End
cSQL += Chr(10) + ""
cSQL += Chr(10) + "	if @cOperacao = 'I' --Efetua a Inclusao"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			set @cmd = 'select @nQtd = count(*) from " + PxCRetLink() + ".dbo.STITULACAO where CODTITULACAO = '+@cTitulaNew"
cSQL += Chr(10) + "			exec sp_executesql @cmd,N'@nQtd int output',@nQtd output "
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			if @nQtd = 0  --Registro ainda nao existe, entao efetua a insercao "
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					set @cmd = 'insert into " + PxCRetLink() + ".dbo.STITULACAO (CODTITULACAO,NOME) values ' "
cSQL += Chr(10) + "					set @cmd = @cmd + '('+@cTitulaNew+','''+@cDescriNew+''')' "
cSQL += Chr(10) + "					begin transaction"
cSQL += Chr(10) + "						exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "					commit"
cSQL += Chr(10) + "					set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "					exec (@cmd)"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					select @error = @@error"
cSQL += Chr(10) + "					if( @error <> 0 )"
cSQL += Chr(10) + "					begin"
cSQL += Chr(10) + "						goto Failure"
cSQL += Chr(10) + "					end"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "	else if @cOperacao = 'U' --Efetua a Alteracao"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + " 		"
cSQL += Chr(10) + "			if @cTitulaOld != @cTitulaNew --Se alterou a CHAVE, verifica se o registro podera ser alterado"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					--Antes de alterar, verifica se pode ser alterado esse registro"
cSQL += Chr(10) + "					set @tableOrigem = 'SX5'+@cEmpresa+'0'"
cSQL += Chr(10) + "									"
cSQL += Chr(10) + "					/* Faz a verificacao na tabela SPROFESSOR */"
cSQL += Chr(10) + "					set @cmd = 'select @nQtd = count(CODTITULACAO)'"
cSQL += Chr(10) + "					set @cmd = @cmd + ' from " + PxCRetLink() + ".dbo.SPROFESSOR'"
cSQL += Chr(10) + "					set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "					exec sp_executesql @cmd,N'@nQtd int output',@nQtd output"
cSQL += Chr(10) + "					if @nQtd > 0"
cSQL += Chr(10) + "						begin"
cSQL += Chr(10) + "							execute dbo.pr_ReturnOperation @tableOrigem,'SPROFESSOR',@nCodTitula,'CODTITULACAO',' ',1,'FF' "
cSQL += Chr(10) + "						end"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + " 			"
cSQL += Chr(10) + "			if @nQtd = 0 --Pode Alterar"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					set @cmd = 'update " + PxCRetLink() + ".dbo.STITULACAO'"
cSQL += Chr(10) + "					set @cmd = @cmd  + ' set CODTITULACAO = '''+@cTitulaNew+''', NOME = '''+@cDescriNew+''''"
cSQL += Chr(10) + "					set @cmd = @cmd  + ' where CODTITULACAO = '''+@cTitulaOld+''''"
cSQL += Chr(10) + "					begin transaction"
cSQL += Chr(10) + "						exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "					commit "
cSQL += Chr(10) + "					set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "					exec (@cmd)"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					select @error = @@error "
cSQL += Chr(10) + "					if( @error <> 0 )"
cSQL += Chr(10) + "					begin"
cSQL += Chr(10) + "						goto Failure"
cSQL += Chr(10) + "					end	"
cSQL += Chr(10) + "				end "
cSQL += Chr(10) + "				"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "	else if @cOperacao = 'D' --Efetua a Exclusao"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			--Antes de excluir, verifica se pode ser excluido esse registro"
cSQL += Chr(10) + "			set @tableOrigem = 'SX5'+@cEmpresa+'0'"
cSQL += Chr(10) + "						"
cSQL += Chr(10) + "			/* Faz a verificacao na tabela SPROFESSOR */"
cSQL += Chr(10) + "			set @cmd = 'select @nQtd = count(CODTITULACAO)'"
cSQL += Chr(10) + "			set @cmd = @cmd + ' from " + PxCRetLink() + ".dbo.SPROFESSOR'"
cSQL += Chr(10) + "			set @cmd = @cmd + ' where CODTITULACAO = '+@cTitulaOld"
cSQL += Chr(10) + "			set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "			exec sp_executesql @cmd,N'@nQtd int output',@nQtd output"
cSQL += Chr(10) + "			if @nQtd > 0"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					execute dbo.pr_ReturnOperation @tableOrigem,'SPROFESSOR',@nCodTitula,'CODTITULACAO',' ',1,'FF' "
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			if @nQtd = 0 --Pode excluir"
cSQL += Chr(10) + "				begin"
cSQL += Chr(10) + "					set @cmd = 'delete from " + PxCRetLink() + ".dbo.STITULACAO'"
cSQL += Chr(10) + "					set @cmd = @cmd  + ' where CODTITULACAO = '''+@cTitulaOld+''''"
cSQL += Chr(10) + "					begin transaction"
cSQL += Chr(10) + "						exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'I'"
cSQL += Chr(10) + "					commit"
cSQL += Chr(10) + "					set @cmd = dbo.success(@cmd)"
cSQL += Chr(10) + "					exec (@cmd)"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "					select @error = @@error"
cSQL += Chr(10) + "					if( @error <> 0 )"
cSQL += Chr(10) + "					begin"
cSQL += Chr(10) + "						goto Failure"
cSQL += Chr(10) + "					end"
cSQL += Chr(10) + "				end"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "		"
cSQL += Chr(10) + "		if (@cOperacao = 'I') or (@nQtd = 0 and (@cOperacao = 'U' OR @cOperacao = 'D'))"
cSQL += Chr(10) + "			begin"
cSQL += Chr(10) + "				--Transação de Log - gravação da tabela LOG_TRANSACTION "
cSQL += Chr(10) + "				begin transaction"
cSQL += Chr(10) + "					exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'D'"
cSQL += Chr(10) + "				commit"
cSQL += Chr(10) + "			end"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "Failure:"
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + "	if( @error <> 0 )"
cSQL += Chr(10) + "	begin"
cSQL += Chr(10) + "		begin transaction"
cSQL += Chr(10) + "			exec dbo.pr_InsertLogTransaction @cmd,@user,@dtproc,@hrproc,@objname,@error,@cChave,'U'"
cSQL += Chr(10) + "		commit"
cSQL += Chr(10) + "	end"
cSQL += Chr(10) + "end"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "end"
ClsSqlApply("PR_TITULACAO",cSQL,PROC)
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a procedure de contabilizacao do limite de credito - pr_ContabCredito³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "	if exists (select name from sysobjects where name = N'pr_ContabCredito' and type = 'P') "
cSQL += Chr(10) + "	begin"
cSQL += Chr(10) + "		drop procedure dbo.pr_ContabCredito"
cSQL += Chr(10) + "	end "
ClsSqlApply("PR_CONTABCREDITO",cSQL,DROP)

cSQL := Chr(10) + "-- ============================================================================================"
cSQL += Chr(10) + "-- Author:		Cesar A. Bianchi"
cSQL += Chr(10) + "-- Create date: 20/01/2009"
cSQL += Chr(10) + "-- Description: Procedure - Realiza a contabilização dos titulos que o cliente possui em aberto "
cSQL += Chr(10) + "--              para alimentacao e controle dos campos de limites financeiros"
cSQL += Chr(10) + "--              A1_MSALDO, A1_SALFIN, A1_SALDUP, A1_SALDUPM, A1_SALFINM "
cSQL += Chr(10) + "-- ============================================================================================"
cSQL += chr(13)+chr(10) 
cSQL += "create procedure dbo.pr_ContabCredito ( " 
cSQL += Chr(10) + "		--Parametros da procedure."
cSQL += Chr(10) + "		@cEmpresa	varchar(2),"
cSQL += Chr(10) + "		@cFilial    varchar(12),"
cSQL += Chr(10) + "		@cCodCli	varchar("+ ClsTamX3("A1_COD") +") --Tamanho padrao da A1_COD"
cSQL += Chr(10) + " )"
cSQL += chr(13)+chr(10)
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + " as "
cSQL += Chr(10) + " begin "
cSQL += Chr(10) + "--Variaveis da procedure"
cSQL += Chr(10) + "	declare @nMSALDO	float"
cSQL += Chr(10) + "	declare @nSALFIN	float"
cSQL += Chr(10) + "	declare @nSALDUP	float"
cSQL += Chr(10) + "	declare @nSALFINM	float"
cSQL += Chr(10) + "	declare @nSALDUPM	float"
cSQL += Chr(10) + "	declare @cTablSE1	varchar(6)"
cSQL += Chr(10) + "	declare @cTablSES	varchar(6)"
cSQL += Chr(10) + "	declare @cTablSA1	varchar(6)"
cSQL += Chr(10) + "	declare @cFilSE1	varchar(12)"
cSQL += Chr(10) + "	declare @cFilSES	varchar(12)"
cSQL += Chr(10) + "	declare @cFilSA1	varchar(12)"
cSQL += Chr(10) + "	declare @cmd		nvarchar(3000)"
cSQL += chr(13)+chr(10)
cSQL += chr(13)+chr(10)
cSQL += Chr(10) + "--Monta os nomes das tabelas conforme empresa em execucao"
cSQL += Chr(10) + "	if len(rtrim(ltrim(@cEmpresa))) = 1"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			set @cEmpresa = '0' + rtrim(ltrim(@cEmpresa))"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "	set @cTablSE1 = 'SE1'+@cEmpresa+'0'"
cSQL += Chr(10) + "	set @cTablSES = 'SES'+@cEmpresa+'0'"
cSQL += Chr(10) + "	set @cTablSA1 = 'SA1'+@cEmpresa+'0'"
cSQL += chr(13)+chr(10)
cSQL += Chr(10) + "	--Define as filiais das tabelas utilizadas (compartilhadas ou exclusivas)"
cSQL += Chr(10) + "	exec dbo.pr_INT_XFILIAL	@cEmpresa, 'SE1', @cFilial, @cFilSE1 output"
cSQL += Chr(10) + "	exec dbo.pr_INT_XFILIAL	@cEmpresa, 'SES', @cFilial, @cFilSES output"
cSQL += Chr(10) + "	exec dbo.pr_INT_XFILIAL	@cEmpresa, 'SA1', @cFilial, @cFilSA1 output"
cSQL += chr(13)+chr(10)
cSQL += Chr(10) + "	--Define o valor do maior saldo (titulo) do cliente em aberto - (A1_MSALDO)"
cSQL += Chr(10) + "	set @cmd = ' SELECT @nMSALDO = MAX(SE1.E1_SALDO) FROM ' + @cTablSE1 + ' SE1 '"
cSQL += Chr(10) + "	set @cmd = @cmd + ' WHERE SE1.E1_FILIAL = ''' + @cFilSE1 + ''''"
cSQL += Chr(10) + "	set @cmd = @cmd + ' AND SE1.E1_CLIENTE = ''' + @cCodCli + ''''"
cSQL += Chr(10) + "	set @cmd = @cmd + ' AND SE1.E1_STATUS <> ''B'''"
cSQL += Chr(10) + "	set @cmd = @cmd + ' AND SE1.D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "	exec sp_executesql @cmd,N'@nMSALDO float output',@nMSALDO output"
cSQL += chr(13)+chr(10)
cSQL += Chr(10) + "	--Define o valor do saldo acumulado dos titulos do cliente - (A1_SALDUP)"
cSQL += Chr(10) + "	set @cmd = 'SELECT @nSALDUP = ISNULL (SUM(SE1.E1_SALDO),0) FROM ' + @cTablSE1 + ' SE1 '"
cSQL += Chr(10) + "	set @cmd = @cmd + ' WHERE SE1.E1_FILIAL = ''' + @cFilSE1 + ''''"
cSQL += Chr(10) + "	set @cmd = @cmd + ' AND SE1.E1_CLIENTE = ''' + @cCodCli + ''''"
cSQL += Chr(10) + "	set @cmd = @cmd + ' AND SE1.E1_STATUS <> ''B'''"
cSQL += Chr(10) + "	set @cmd = @cmd + ' AND SE1.D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "	exec sp_executesql @cmd,N'@nSALDUP float output',@nSALDUP output"
cSQL += chr(13)+chr(10)
cSQL += Chr(10) + "	--Define o valor do saldo acumulado dos titulos do cliente em MOEDA FORTE - (A1_SALDUPM)"
cSQL += Chr(10) + "	--Moeda forte sempre é igual a moeda corrente pois nao existem clientes educacionais fora do BRASIL"
cSQL += Chr(10) + "	set @nSALDUPM = @nSALDUP"
cSQL += chr(13)+chr(10)
cSQL += Chr(10) + "	--Define o valor do saldo acumulado dos titulos que incidem no limite de credito secundario (A1_SALFIN)"
cSQL += Chr(10) + "	set @cmd = 'SELECT @nSALFIN = ISNULL (SUM(SE1.E1_SALDO),0) FROM ' + @cTablSE1 + + ' SE1, ' + @cTablSES + ' SES '"
cSQL += Chr(10) + "	set @cmd = @cmd + ' WHERE SE1.E1_FILIAL = ''' + @cFilSE1 + ''''"
cSQL += Chr(10) + "	set @cmd = @cmd + ' AND SES.ES_FILIAL = ''' + @cFilSES + ''''"
cSQL += Chr(10) + "	set @cmd = @cmd + ' AND SE1.E1_CLIENTE = ''' + @cCodCli + ''''"
cSQL += Chr(10) + "	set @cmd = @cmd + ' AND SE1.E1_STATUS <> ''B'''"
cSQL += Chr(10) + "	set @cmd = @cmd + ' AND SE1.E1_TIPO = SES.ES_TIPO '"
cSQL += Chr(10) + "	set @cmd = @cmd + ' AND SES.ES_SALDUP = ''2'''"
cSQL += Chr(10) + "	set @cmd = @cmd + ' AND SE1.D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "	set @cmd = @cmd + ' AND SES.D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "	exec sp_executesql @cmd,N'@nSALFIN float output',@nSALFIN output"
cSQL += chr(13)+chr(10)
cSQL +=	Chr(10) + "	--Define o valor do saldo acumulado dos titulos que incidem no limite de credito secundario em MOEDA FORTE (A1_SALFINM)"
cSQL +=	Chr(10) + "	--Moeda forte sempre é igual a moeda corrente pois nao existem clientes educacionais fora do BRASIL"
cSQL +=	Chr(10) + "	set @nSALFINM = @nSALFIN"
cSQL += chr(13)+chr(10)
cSQL +=	Chr(10) + "	"
cSQL +=	Chr(10) + "	--Troca por 0 (zero) os valores que retornaram NULL pela funcao de MAX"
cSQL +=	Chr(10) + "	If (@nMSALDO) is null"
cSQL +=	Chr(10) + "		begin"
cSQL +=	Chr(10) + "			set @nMSALDO = 0"
cSQL +=	Chr(10) + "		end"
cSQL +=	Chr(10) + "	If (@nSALFIN) is null "
cSQL +=	Chr(10) + "		begin"
cSQL +=	Chr(10) + "			set @nSALFIN = 0"
cSQL +=	Chr(10) + "		end"
cSQL +=	Chr(10) + "	If (@nSALFINM) is null"
cSQL +=	Chr(10) + "		begin"
cSQL +=	Chr(10) + "			set @nSALFINM = 0"
cSQL +=	Chr(10) + "		end"
cSQL +=	Chr(10) + "	If (@nSALDUP) is null"
cSQL +=	Chr(10) + "		begin"
cSQL +=	Chr(10) + "			set @nSALDUP = 0"
cSQL +=	Chr(10) + "		end"
cSQL +=	Chr(10) + "	If (@nSALDUPM) is null"
cSQL +=	Chr(10) + "		begin"
cSQL +=	Chr(10) + "			set @nSALDUPM = 0"
cSQL +=	Chr(10) + "		end	"
cSQL += chr(13)+chr(10)
cSQL +=	Chr(10) + "	--Atualiza a SA1 com os valores contabilizados acima."
cSQL +=	Chr(10) + "	set @cmd = 'UPDATE ' + @cTablSA1 + ' SET '"
cSQL +=	Chr(10) + "	set @cmd = @cmd + ' A1_MSALDO = '  + convert(varchar,@nMSALDO)  + ' , '"
cSQL +=	Chr(10) + "	set @cmd = @cmd + ' A1_SALFIN = '  + convert(varchar,@nSALFIN)  + ' , '"
cSQL +=	Chr(10) + "	set @cmd = @cmd + ' A1_SALFINM = ' + convert(varchar,@nSALFINM) + ' , '"
cSQL +=	Chr(10) + "	set @cmd = @cmd + ' A1_SALDUP = '  + convert(varchar,@nSALDUP)  + ' , '"
cSQL +=	Chr(10) + "	set @cmd = @cmd + ' A1_SALDUPM = ' + convert(varchar,@nSALDUPM)"
cSQL +=	Chr(10) + "	set @cmd = @cmd + ' WHERE A1_FILIAL = ''' + @cFilSA1 + ''''"
cSQL +=	Chr(10) + "	set @cmd = @cmd + ' AND A1_COD = ''' +  @cCodCli + ''''"
cSQL +=	Chr(10) + "	set @cmd = @cmd + ' AND D_E_L_E_T_ = '' '''"
cSQL +=	Chr(10) + "	set @cmd = dbo.success(@cmd) "
cSQL +=	Chr(10) + "	exec( @cmd ) "
cSQL +=	Chr(10) + "end"
ClsSqlApply("PR_CONTABCREDITO",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a procedure que alimenta os campos de desconto condicional - pr_CalcDescontoCond³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "	if exists (select name from sysobjects where name = N'pr_CalcDescontoCond' and type = 'P') "
cSQL += Chr(10) + "	begin"
cSQL += Chr(10) + "		drop procedure dbo.pr_CalcDescontoCond"
cSQL += Chr(10) + "	end "
ClsSqlApply("PR_CALCDESCONTOCOND",cSQL,DROP)

cSQL := Chr(10) + "-- ======================================================================================================"
cSQL += Chr(10) + "-- |Author:         Cesar A. Bianchi                                                                  	|"
cSQL += Chr(10) + "-- |Date:           12/08/2010                                                                        	|"
cSQL += Chr(10) + "-- |Description:	Alimenta os campos de desconto condicional (E1_DESC1, E1_DESC2 e E1_DESC3 quando o ti-	|"
cSQL += Chr(10) + "-- |            	tutlo gerado pertencer a um plano de pagamento que possua cadastro de descontos condi-	|"
cSQL += Chr(10) + "-- |                cionais dentro do Microsiga Protheus.                                             	|"
cSQL += Chr(10) + "-- ======================================================================================================"
cSQL += Chr(10) + "CREATE PROCEDURE [dbo].[pr_CalcDescontoCond] "
cSQL += Chr(10) + "		--Declara parametros"
cSQL += Chr(10) + "		@cEmpresa varchar(2),"
cSQL += Chr(10) + "		@nColigada int,"
cSQL += Chr(10) + "		@nID int,"
cSQL += Chr(10) + "		@cOperacao varchar(1),"
cSQL += Chr(10) + "		@cE1_FILIAL varchar(12),"
cSQL += Chr(10) + "		@cE1_PREFIXO varchar(3),"
cSQL += Chr(10) + "		@cE1_NUM varchar(9),"
cSQL += Chr(10) + "		@cE1_PARCELA varchar(2),"
cSQL += Chr(10) + "		@cE1_TIPO varchar(3),"
cSQL += Chr(10) + "		@nE1_IDLAN bigint,"
cSQL += Chr(10) + "		@cE1_NUMRA varchar(20),"
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "		@cE1_TURMA varchar(20),"
EndIf
cSQL += Chr(10) + "		@cIDPARCELA int,"
cSQL += Chr(10) + "		@cGrupo varchar (2),"
cSQL += Chr(10) + "		@cPRFilial varchar (12)"
//Criptografa a procedure
If !ClsIsDev()
	cSQL += Chr(10) + 	"  WITH ENCRYPTION "
endif
cSQL += Chr(10) + "As"
cSQL += Chr(10) + "Begin"
cSQL += Chr(10) + "    --Declaracao de Variaveis"
cSQL += Chr(10) + "    declare @cQuery nvarchar(1000)"
cSQL += Chr(10) + "    declare @nRecno nvarchar(20)"
cSQL += Chr(10) + "    declare @nIdPerlet bigint"
cSQL += Chr(10) + "    declare @cCodPlnPgt varchar(10)"
cSQL += Chr(10) + "    declare @nExistFRH int"
cSQL += Chr(10) + "    declare @nExistPln int"
cSQL += Chr(10) + "    declare @nExistFld int"
cSQL += Chr(10) + "    declare @nE1_DESC1 float"
cSQL += Chr(10) + "    declare @nE1_DESC2 float"
cSQL += Chr(10) + "    declare @nE1_DESC3 float"
cSQL += Chr(10) + "    declare @cE1_DATAD1 varchar(8)"
cSQL += Chr(10) + "    declare @cE1_DATAD2 varchar(8)"
cSQL += Chr(10) + "    declare @cE1_DATAD3 varchar(8)"
cSQL += Chr(10) + "    declare @nExistParc int"
cSQL += Chr(10)         
cSQL += Chr(10) + "		if @cGrupo IS NOT NULL"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10)			
cSQL += Chr(10) + "			set @cEmpresa = @cGrupo"
cSQL += Chr(10) + "			set @cE1_FILIAL = @cPRFilial"
cSQL += Chr(10)				
cSQL += Chr(10) + "			--Busca a filial correta (compartilhada ou exclusiva)"
cSQL += Chr(10) + "			exec dbo.pr_INT_XFILIAL	@cEmpresa, 'SE1', @cE1_FILIAL, @cE1_FILIAL output"
cSQL += Chr(10) + "		end"
cSQL += Chr(10) + "	else"
cSQL += Chr(10) + "		begin"
cSQL += Chr(10) + "			--Busca a filial correta (compartilhada ou exclusiva)"
cSQL += Chr(10) + "			exec dbo.pr_INT_XFILIAL	@cEmpresa, 'SE1', @cE1_FILIAL, @cE1_FILIAL output"	
cSQL += Chr(10) + "		end"
cSQL += Chr(10)        
cSQL += Chr(10) + "    --Verifica se existe as tabelas de Descontos condicionas na base do Protheus"
cSQL += Chr(10) + "    select @nExistFRH = count(*) from TOP_FIELD where FIELD_TABLE like '%FRH'+@cEmpresa+'0'"
cSQL += Chr(10)     
cSQL += Chr(10) + "    --Verifica se possui os campos de desconto condicional na SE1"
cSQL += Chr(10) + "    select @nExistFld = count(*) from TOP_FIELD where FIELD_NAME like 'E1_DESCON1'"
cSQL += Chr(10)  
cSQL += Chr(10) + "    if (@nExistFRH) > 0 and (@nExistFld) > 0 and (@cIDPARCELA) > 0"
cSQL += Chr(10) + "        begin"
cSQL += Chr(10) 
cSQL += Chr(10) + "            --Coleta o IdPerlet e o Plano de Pagamento associado ao titulo
cSQL += Chr(10) + "            set @cQuery = 'SELECT @nIdPerlet = SCONTRATO.IDPERLET, @cCodPlnPgt = SCONTRATO.CODPLANOPGTO '
cSQL += Chr(10) + "            set @cQuery = @cQuery + ' FROM '
cSQL += Chr(10) + "            set @cQuery = @cQuery + '" + PxCRetLink() +".dbo.SPARCELA SPARCELA (NOLOCK),'
cSQL += Chr(10) + "            set @cQuery = @cQuery + '" + PxCRetLink() +".dbo.SCONTRATO SCONTRATO (NOLOCK) '
cSQL += Chr(10) + "            set @cQuery = @cQuery + ' WHERE '
cSQL += Chr(10) + "            set @cQuery = @cQuery + ' SPARCELA.CODCOLIGADA = ' + convert(varchar(2),@nColigada)
cSQL += Chr(10) + "            set @cQuery = @cQuery + ' AND SPARCELA.IDPARCELA = ' + convert(varchar(6),@cIDPARCELA)
cSQL += Chr(10) + "            set @cQuery = @cQuery + ' AND SCONTRATO.CODCOLIGADA = ' + convert(varchar(2),@nColigada)
cSQL += Chr(10) + "            set @cQuery = @cQuery + ' AND SCONTRATO.CODCONTRATO = SPARCELA.CODCONTRATO '
cSQL += Chr(10) + "            set @cQuery = dbo.success(@cQuery)
cSQL += Chr(10) + "            exec sp_executesql @cQuery,N'@nIdPerlet bigint output,@cCodPlnPgt varchar(10) output', @nIdPerlet output,@cCodPlnPgt output
cSQL += Chr(10) 
cSQL += Chr(10) + "            --Verifica se o Plano de Pagamento selecionado pois descontos condicionais cadastrados na FRH"
cSQL += Chr(10) + "            set @cQuery = 'SELECT @nExistPln = COUNT(*) FROM FRH' + @cEmpresa+'0'"
cSQL += Chr(10) + "            set @cQuery = @cQuery + ' WHERE '"
cSQL += Chr(10) + "            set @cQuery = @cQuery + ' FRH_FILIAL = ''' + @cE1_FILIAL + ''''"
cSQL += Chr(10) + "            set @cQuery = @cQuery + ' AND FRH_CODCOL = ''' + convert(varchar(8),@nColigada) + ''''"
cSQL += Chr(10) + "            set @cQuery = @cQuery + ' AND FRH_IDPERL = ''' + convert(varchar(8),@nIdPerlet) + ''''"
cSQL += Chr(10) + "            set @cQuery = @cQuery + ' AND FRH_PLNPGT = ''' + @cCodPlnPgt + ''''"
cSQL += Chr(10) + "            set @cQuery = @cQuery + ' AND D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "            set @cQuery = dbo.success(@cQuery)"
cSQL += Chr(10) + "            exec sp_executesql @cQuery,N'@nExistPln int output', @nExistPln output"
cSQL += Chr(10)                
cSQL += Chr(10) + "				--Verifica se existe a parcela selecionada no plano selecionado "
cSQL += Chr(10) + "				If (@nExistPln) > 0  "
cSQL += Chr(10) + "				Begin "
cSQL += Chr(10) + "            		set @cQuery = 'SELECT @nExistParc = COUNT(*) ' "
cSQL += Chr(10) + "            		set @cQuery = @cQuery + ' FROM ' "
cSQL += Chr(10) + "            		set @cQuery = @cQuery + ' FRI' + @cEmpresa + '0' "
cSQL += Chr(10) + "            		set @cQuery = @cQuery + ' WHERE ' "
cSQL += Chr(10) + "            		set @cQuery = @cQuery + ' FRI_FILIAL = ''' +  @cE1_FILIAL + '''' "
cSQL += Chr(10) + "            		set @cQuery = @cQuery + ' AND FRI_CODCOL = ''' + convert(varchar(8),@nColigada) + '''' "
cSQL += Chr(10) + "            		set @cQuery = @cQuery + ' AND FRI_IDPERL = ''' + convert(varchar(4),@nIdPerlet) + '''' "
cSQL += Chr(10) + "            		set @cQuery = @cQuery + ' AND FRI_PLNPGT = ''' + @cCodPlnPgt + '''' "
cSQL += Chr(10) + "           		set @cQuery = @cQuery + ' AND FRI_PARC = ''' + @cE1_PARCELA + '''' "
cSQL += Chr(10) + "           		set @cQuery = @cQuery + ' AND D_E_L_E_T_ = '' ''' "
cSQL += Chr(10) + "           		set @cQuery = dbo.success(@cQuery) "
cSQL += Chr(10) + "            		exec sp_executesql @cQuery,N'@nExistParc int output',@nExistParc output "
cSQL += Chr(10) + "				End "
cSQL += Chr(10)                
cSQL += Chr(10) + "				If (@nExistPln) > 0 and (@nExistParc) > 0
cSQL += Chr(10) + "                Begin"
cSQL += Chr(10)
cSQL += Chr(10) + "                    --Coleta os valores de descontos e as datas limites na FRI"
cSQL += Chr(10) + "                    set @cQuery = 'SELECT @nE1_DESC1 = FRI_PERC1, '"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' @nE1_DESC2 = FRI_PERC2, '"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' @nE1_DESC3 = FRI_PERC3, '"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' @cE1_DATAD1 = FRI_DATE1, '"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' @cE1_DATAD2 = FRI_DATE2, '"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' @cE1_DATAD3 = FRI_DATE3 ' "
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' FROM '"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' FRI' + @cEmpresa + '0'"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' WHERE '"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' FRI_FILIAL = ''' +  @cE1_FILIAL + ''''"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' AND FRI_CODCOL = ''' + convert(varchar(8),@nColigada) + ''''"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' AND FRI_IDPERL = ''' + convert(varchar(4),@nIdPerlet) + ''''"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' AND FRI_PLNPGT = ''' + @cCodPlnPgt + ''''"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' AND FRI_PARC = ''' + @cE1_PARCELA + ''''"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' AND D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "                    set @cQuery = dbo.success(@cQuery)"
cSQL += Chr(10) + "                    exec sp_executesql @cQuery,N'@nE1_DESC1 float output,@nE1_DESC2 float output,@nE1_DESC3 float output,@cE1_DATAD1 varchar(8) output,@cE1_DATAD2 varchar(8) output,@cE1_DATAD3 varchar(8) output',@nE1_DESC1 output,@nE1_DESC2 output,@nE1_DESC3 output,@cE1_DATAD1 output,@cE1_DATAD2 output,@cE1_DATAD3 output"
cSQL += Chr(10) 
cSQL += Chr(10) + "                    --Define valores vazios para as variaveis caso alguma esteja como null"
cSQL += Chr(10) + "                    If (@nE1_DESC1) is null"
cSQL += Chr(10) + "                        begin"
cSQL += Chr(10) + "                            set @nE1_DESC1 = 0"
cSQL += Chr(10) + "                        end"
cSQL += Chr(10) + "                    If (@nE1_DESC2) is null"
cSQL += Chr(10) + "                        begin"
cSQL += Chr(10) + "                            set @nE1_DESC2 = 0"
cSQL += Chr(10) + "                        end"
cSQL += Chr(10) + "                    If (@nE1_DESC3) is null"
cSQL += Chr(10) + "                        begin"
cSQL += Chr(10) + "                            set @nE1_DESC3 = 0"
cSQL += Chr(10) + "                        end"
cSQL += Chr(10) + "                    If (@cE1_DATAD1) is null"
cSQL += Chr(10) + "                        begin"
cSQL += Chr(10) + "                            set @cE1_DATAD1 = ' '"
cSQL += Chr(10) + "                        end"
cSQL += Chr(10) + "                    If (@cE1_DATAD2) is null"
cSQL += Chr(10) + "                        begin"
cSQL += Chr(10) + "                            set @cE1_DATAD2 = ' '"
cSQL += Chr(10) + "                        end"
cSQL += Chr(10) + "                    If (@cE1_DATAD3) is null"
cSQL += Chr(10) + "                        begin"
cSQL += Chr(10) + "                            set @cE1_DATAD3 = ' '"
cSQL += Chr(10) + "                        end"
cSQL += Chr(10) 
cSQL += Chr(10) + "                    --Faz o Update na SE1    "
cSQL += Chr(10) + "                    set @cQuery = 'UPDATE SE1' + @cEmpresa + '0'"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' SET E1_DESCON1 = ' + convert(varchar,@nE1_DESC1) + ', '"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' E1_DESCON2 = ' + convert(varchar,@nE1_DESC2) + ', '"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' E1_DESCON3 = ' + convert(varchar,@nE1_DESC3) + ', '"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' E1_DTDESC1 = ''' + @cE1_DATAD1 + ''','"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' E1_DTDESC2 = ''' + @cE1_DATAD2 + ''','"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' E1_DTDESC3 = ''' + @cE1_DATAD3 + ''''"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' WHERE E1_FILIAL = ''' +  @cE1_FILIAL + ''''"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' AND E1_PREFIXO = ''' + @cE1_PREFIXO + ''''"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' AND E1_NUM = ''' + @cE1_NUM + ''''"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' AND E1_PARCELA = ''' + @cE1_PARCELA + ''''"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' AND E1_TIPO = ''' + @cE1_TIPO + ''''"
cSQL += Chr(10) + "                    set @cQuery = @cQuery + ' AND D_E_L_E_T_ = '' '''"
cSQL += Chr(10) + "                    set @cQuery = dbo.success(@cQuery)"
cSQL += Chr(10) + "                    exec(@cQuery)"
cSQL += Chr(10) + "                End"
cSQL += Chr(10) + "        End"
cSQL += Chr(10) + "End"
ClsSqlApply("PR_CALCDESCONTOCOND",cSQL,PROC)

return aRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCAtuSX3
Funcao de processamento da gravacao do SX3 - Campos

@author  Alberto Deviciente
@version P10
@since 	 17/06/08
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCAtuSX3()
Local aSX3           := {}				//Array com os campos das tabelas
Local aEstrut        := {}              //Array com a estrutura da tabela SX3
Local i              := 0				//Laco para contador
Local j              := 0				//Laco para contador
Local lSX3	         := .F.             //Indica se houve atualizacao
Local cTexto         := ''				//String para msg ao fim do processo
Local cAlias         := ''				//String para utilizacao do noem da tabela
Local cUsadoObr		 := ''				//String que servira para cadastrar um campo como "USADO" em campos obrigatorios
Local cReservObr	 := ''				//String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
Local cUsadoOpc		 := ''				//String que servira para cadastrar um campo como "USADO" em campos opcionais
Local cReservOpc	 := ''				//String que servira para cadastrar um campo como "Reservado" em campos opcionais
Local cUsadoNao		 := ''				//String que servira para cadastrar um campo como "USADO" em campos fora de uso
Local cReservNao	 := ''				//String que servira para cadastrar um campo como "Reservado" em campos fora de uso
Local lAtu 			 := .F.
Local cPos			 := 0				//Variavel que usado como auxilio na criacao da proxima ordem

local cRMver			:= ClsVerBsRM()	// pega a versão do RM

Local cReserv 		 := ""
Local cUsado		 := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//Define a estrutura do array
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

dbSelectArea("SX3")
SX3->(DbSetOrder(2))//X3_CAMPO

//ÚÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//Seleciona as informacoes de alguns campos para uso posterior
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If SX3->( dbSeek("A6_NOME") ) //Este campo eh obrigatorio e permite alterar
	cUsadoObr	:= SX3->X3_USADO
	cReservObr	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("E1_VLBOLSA") ) //Este campo eh opcional e permite alterar
	cUsadoOpc	:= SX3->X3_USADO
	cReservOpc	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_FILIAL") ) //Este campo nao eh usado
	cUsadoNao	:= SX3->X3_USADO
	cReservNao	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("RA_CC") ) //este campo eh obrigatorio e nao permite alterar
    cReserv := SX3->X3_RESERV 	
    cUsado	:= SX3->X3_USADO   		
Endif

If SX3->( dbSeek("RA_ESTADO") )
	RecLock("SX3", .F.)
	SX3->X3_RESERV := cReservObr
	SX3->X3_USADO  := cUsadoObr  
	SX3->X3_OBRIGAT:= "€"
	SX3->( MsUnLock() )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Habilita campo RA_CODTIT para SIGARSP³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->( dbSeek("RA_CODTIT") )
	RecLock("SX3", .F.)
	SX3->X3_USADO 	:= cUsado
	SX3->X3_RESERV 	:= cReserv
	SX3->(msUnLock())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige a pictvar dos campos E1_NIVENS e E1_PLNPAG ³
//³que foram inicialmente criadas incorretamente      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->(dbSeek("RA_NIVENS")) .and. !Empty(SE1->E1_PICTVAR)
	RecLock("SX3", .F.)
	SX3->X3_PICTVAR := ""
	SX3->(msUnLock())
EndIf
If SX3->(dbSeek("RA_PLNPAG")) .and. !Empty(SE1->E1_PICTVAR)
	RecLock("SX3", .F.)
	SX3->X3_PICTVAR := ""
	SX3->(msUnLock())
EndIf

SX3->(DbSetOrder(1)) //X3_ARQUIVO+X3_ORDEM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Novos campos relacionados a Folha de Pagamento SRO e SRC³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Verifica qual eh a ultima ordem para incluir o registro na proxima ordem
cPos := ""
SX3->( MsSeek( "SRO" ) )
While SX3->( ! Eof() .And. Left( X3_ARQUIVO, 3 ) == "SRO" )
	cPos := SX3->X3_ORDEM
	SX3->( dbSkip() )
Enddo                         

//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SRO",;								//Arquivo
    		cPos,;								//Ordem
			"RO_ITEMCTB",;						//Campo
			"C",;								//Tipo
			9,;									//Tamanho
			0,;									//Decimal
			"ItemContabil",;					//Titulo
			"PartiContable",;					//Titulo SPA
			"ItemContabil",;			    	//Titulo ENG
			"It.Accounting",;			  		//Descricao
			"Partida contable",;			 	//Descricao SPA
			"Item Accounting",;			 		//Descricao ENG
			"@!",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */

//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SRO",;								//Arquivo
    		cPos,;								//Ordem
			"RO_CLASSVL",;						//Campo
			"C",;								//Tipo
			9,;									//Tamanho
			0,;									//Decimal
			"Classe Valor",;					//Titulo
			"Clase de valor",;					//Titulo SPA
			"Class Value",;			    		//Titulo ENG
			"Classe Valor",;			  		//Descricao
			"Clase de valor",;					//Descricao SPA
			"Class Value",;		   		 		//Descricao ENG
			"@!",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Novos campos relacionados a Folha de Pagamento SRO e SRC³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Verifica qual eh a ultima ordem para incluir o registro na proxima ordem
cPos := ""
SX3->( MsSeek( "SRC" ) )
While SX3->( ! Eof() .And. Left( X3_ARQUIVO, 3 ) == "SRC" )
	cPos := SX3->X3_ORDEM
	SX3->( dbSkip() )
Enddo                         

//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SRC",;								//Arquivo
    		cPos,;								//Ordem
			"RC_ITEMCTB",;						//Campo
			"C",;								//Tipo
			9,;									//Tamanho
			0,;									//Decimal
			"ItemContabil",;					//Titulo
			"PartiContable",;					//Titulo SPA
			"ItemContabil",;			    	//Titulo ENG
			"It.Accounting",;			  		//Descricao
			"Partida contable",;			 	//Descricao SPA
			"Item Accounting",;			 		//Descricao ENG
			"@!",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */

//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SRC",;								//Arquivo
    		cPos,;								//Ordem
			"RC_CLASSVL",;						//Campo
			"C",;								//Tipo
			9,;									//Tamanho
			0,;									//Decimal
			"Classe Valor",;					//Titulo
			"Clase de valor",;					//Titulo SPA
			"Class Value",;			    		//Titulo ENG
			"Classe Valor",;			  		//Descricao
			"Clase de valor",;					//Descricao SPA
			"Class Value",;		   		 		//Descricao ENG
			"@!",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Novos campos relacionados a Folha de Pagamento SA1. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ       
cPos := ""
SX3->( MsSeek( "SA1" ) )
While SX3->( ! Eof() .And. Left( X3_ARQUIVO, 3 ) == "SA1" )
	cPos := SX3->X3_ORDEM
	SX3->( dbSkip() )
Enddo                         

//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SA1",;								//Arquivo
    		cPos,;								//Ordem
			"A1_ORIGEM",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Orig. Client",;					//Titulo
			"Cliente Orig.",;					//Titulo SPA
			"ClientSource",;			    	//Titulo ENG
			"Origem do Cliente",;				//Descricao
			"Cliente Origen",;			 		//Descricao SPA
			"Client Source",;					//Descricao ENG
			"@!",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */

cPos := ""
// Verifica qual eh a ultima ordem para incluir o registro na proxima ordem
SX3->( MsSeek( "SE1" ) )
While SX3->( ! Eof() .And. Left( X3_ARQUIVO, 3 ) == "SE1" )
	cPos := SX3->X3_ORDEM
	SX3->( dbSkip() )
Enddo                         

//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SE1",;								//Arquivo
    		cPos,;								//Ordem
			"E1_IDLAN",;						//Campo
			"N",;								//Tipo
			9,;									//Tamanho
			0,;									//Decimal
			"Nr. Docto",;						//Titulo
			"Nr. Docto",;						//Titulo SPA
			"Number. Doc",;				    	//Titulo ENG
			"NR. Documento na FLAN",;			//Descricao
			"NR. Documento na FLAN",;			//Descricao SPA
			"Number. Doc in FLAN",;			//Descricao ENG
			"",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
		   	
//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SE1",;								//Arquivo
    		cPos,;								//Ordem
			"E1_MULTDIA",;						//Campo
			"N",;								//Tipo
			9,;									//Tamanho
			2,;									//Decimal
			"Multa ao dia",;					//Titulo
			"Bonito día",;			   			//Titulo SPA
			"Fine day",;			    		//Titulo ENG
			"Multa ao dia",;					//Descricao
			"Bonito día",;				 		//Descricao SPA
			"Fine day",;			   			//Descricao ENG
			"",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
		   	
		   	
//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SE1",;								//Arquivo
    		cPos,;								//Ordem
			"E1_IDAPLIC",;						//Campo
			"N",;								//Tipo
			9,;									//Tamanho
			0,;									//Decimal
			"Matriz Aplic",;					//Titulo
			"Matrix Aplic",;					//Titulo SPA
			"Matrix Applied",;			    	//Titulo ENG
			"Matriz Aplicada",;					//Descricao
			"Matrix Aplicada",;					//Descricao SPA
			"Matrix Applied",;					//Descricao ENG
			"",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
		   	
//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SE1",;								//Arquivo
    		cPos,;								//Ordem
			"E1_VLBOLP",;						//Campo
			"N",;								//Tipo
			15,;								//Tamanho
			2,;									//Decimal
			"Bolsa Pontu.",;					//Titulo
			"ValorAcc.dePuntualidad",;//Titulo SPA
			"ValueStockPunct.",;			    //Titulo ENG
			"Valor Bolsa Pontualidade",;		//Descricao
			"Valor de las acc. de Puntualidad",;//Descricao SPA
			"Value Stock Punctuality",;	  		//Descricao ENG
			"@E 999,999,999,999.99",;			//Picture
			'',;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
		   	
		   	
//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SE1",;								//Arquivo
    		cPos,;								//Ordem
			"E1_SERVICO",;						//Campo
			"C",;								//Tipo
			10,;								//Tamanho
			0,;									//Decimal
			"Cod. Servico",;					//Titulo
			"Código de servicio",;				//Titulo SPA
			"Service Code",;			    	//Titulo ENG
			"Codigo do Servico",;				//Descricao
			"Código de servicio",;				//Descricao SPA
			"Service Code",;					//Descricao ENG
			"@!",;								//Picture
			'',;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
		   	
//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SE1",;								//Arquivo
    		cPos,;								//Ordem
			"E1_IDBOLET",;						//Campo
			"N",;								//Tipo
			9,;									//Tamanho
			0,;									//Decimal
			"Id Boleto",;						//Titulo
			"Id Boleto",;						//Titulo SPA
			"Id Boleto",;				    	//Titulo ENG
			"Id Boleto",;						//Descricao
			"Id Boleto",;						//Descricao SPA
			"Id Boleto",;						//Descricao ENG
			"",;								//Picture
			'',;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
		   	
//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SE1",;								//Arquivo
    		cPos,;		  						//Ordem
			"E1_NUMINSC",;						//Campo
			"N",;								//Tipo
			15,;								//Tamanho
			0,;									//Decimal
			"Num. Inscr.",;						//Titulo
			"Num. FEE.",;						//Titulo SPA
			"Reg. Number.",;		   			//Titulo ENG
			"Numero Inscricao",;				//Descricao
			"Número FEE",;			  			//Descricao SPA
			"Registration Number",;				//Descricao ENG
			"",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
		   	
//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SE1",;								//Arquivo
    		cPos,;								//Ordem
			"E1_PROCEL",;						//Campo
			"N",;								//Tipo
			15,;								//Tamanho
			0,;									//Decimal
			"Proc. Sel.",;						//Titulo
			"Proceso de Selección",;			//Titulo SPA
			"Sel. Process.",;				   	//Titulo ENG
			"Proc. Seletivo",;					//Descricao
			"Proceso de Selección",;			//Descricao SPA
			"Selection Process",;				//Descricao ENG
			"",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
		   	

If ClsVersion("TIT_TURMA") 
	//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
	if cPos >= "99"
		if SubStr(cPos,2,1) == "9"
			cPos := soma1(SubStr(cPos,1,1))+"0"
		else
			cPos := soma1(cPos)
		endif
	else
		cPos := soma1(cPos)
		cPos := StrZero(val(cPos), 2)
	endif

	aAdd(aSX3,{ "SE1",;								//Arquivo
	    		cPos,;								//Ordem
				"E1_TURMA",;						//Campo
				"C",;								//Tipo
				20,;								//Tamanho
				0,;									//Decimal
				"Turma",;							//Titulo
				"Grupo",;							//Titulo SPA
				"Class",;			    			//Titulo ENG
				"Turma",;							//Descricao
				"Grupo",;							//Descricao SPA
				"Class",;							//Descricao ENG
				"",;								//Picture
				'',;								//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
				"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
				"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
			   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
EndIf

If ClsVersion("TIT_PRODUTO")
	//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
	if cPos >= "99"
		if SubStr(cPos,2,1) == "9"
			cPos := soma1(SubStr(cPos,1,1))+"0"
		else
			cPos := soma1(cPos)
		endif
	else
		cPos := soma1(cPos)
		cPos := StrZero(val(cPos), 2)
	endif
	
	aAdd(aSX3,{	"SE1",;								//Arquivo
				cPos ,;				   				//Ordem
				"E1_PRODUTO",;						//Campo
				"C",;								//Tipo
				TamSX3("B1_COD")[1],;				//Tamanho
				0,;									//Decimal
				STR0024,;						    //Titulo
				STR0024,;						    //Titulo
				STR0024,;						    //Titulo
				STR0024,;	    					//Descricao
				STR0024,;	    					//Descricao
				STR0024,;	    					//Descricao
				"@!",;				  				//Picture
				"",;								//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"SB1",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
				"","","",;							//CONTEXT, OBRIGAT, VLDUSER
				"","","",;							//CBOX, CBOX SPA, CBOX ENG
				"","","","030","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME 
EndIf

If ClsVersion("TIT_NENSINO")		   			   	
	//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
	if cPos >= "99"
		if SubStr(cPos,2,1) == "9"
			cPos := soma1(SubStr(cPos,1,1))+"0"
		else
			cPos := soma1(cPos)
		endif
	else
		cPos := soma1(cPos)
		cPos := StrZero(val(cPos), 2)
	endif
	 
	aAdd(aSX3,{ "SE1",;								//Arquivo
	    		cPos,;								//Ordem
				"E1_NIVENS",;						//Campo
				"N",;								//Tipo
				10,;								//Tamanho
				0,;									//Decimal
				STR0022,;							//Titulo
				STR0022,;							//Titulo SPA
				STR0022,;			    			//Titulo ENG
				STR0022,;							//Descricao
				STR0022,;							//Descricao SPA
				STR0022,;							//Descricao ENG
				"",;								//Picture
				'',;								//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
				"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
				"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
			   	"@R","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
EndIf

If ClsVersion("TIT_PLNPAG")		   	
	//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
	if cPos >= "99"
		if SubStr(cPos,2,1) == "9"
			cPos := soma1(SubStr(cPos,1,1))+"0"
		else
			cPos := soma1(cPos)
		endif
	else
		cPos := soma1(cPos)
		cPos := StrZero(val(cPos), 2)
	endif
	 
	aAdd(aSX3,{ "SE1",;								//Arquivo
	    		cPos,;								//Ordem
				"E1_PLNPAG",;						//Campo
				"C",;								//Tipo
				10,;								//Tamanho
				0,;									//Decimal
				STR0023,;							//Titulo
				STR0023,;							//Titulo SPA
				STR0023,;			    			//Titulo ENG
				STR0023,;							//Descricao
				STR0023,;							//Descricao SPA
				STR0023,;							//Descricao ENG
				"@!",;								//Picture
				'',;								//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
				"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
				"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
			   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
EndIf
	   		   			   	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Novos campos relacionados a Conta Caixa SA6             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Verifica qual eh a ultima ordem para incluir o registro na proxima ordem
cPos := ""
SX3->( MsSeek( "SA6" ) )
While SX3->( ! Eof() .And. Left( X3_ARQUIVO, 3 ) == "SA6" )
	cPos := SX3->X3_ORDEM
	SX3->( dbSkip() )
Enddo                         

//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif

aAdd(aSX3,{ "SA6",;						//Arquivo
    		cPos,;						//Ordem
			"A6_CODCXA",;				//Campo
			"C",;						//Tipo
			10,;						//Tamanho
			0,;							//Decimal
			"Conta Caixa",;				//Titulo
			"Cuenta de caja",;			//Titulo SPA
			"Cash Account",;			  //Titulo ENG
			"Conta Caixa",;				//Descricao
			"Cuenta de caja",;			//Descricao SPA
			"Cash Account",;			//Descricao ENG
			"@!",;						//Picture
			'',; 						//VALID
			cUsadoNao,;					//USADO
			"IIF(Inclui,M070CodCxa(), M->A6_CODCXA)",;			//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReservObr,;				//RESERV
			"","","","N","V",;			//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;					//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  		//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */

if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif
aAdd(aSX3,{ "SA6",;								//Arquivo
    		cPos,;								//Ordem
			"A6_CARTEIR",;						//Campo
			"C",;								//Tipo
			3,;									//Tamanho
			0,;									//Decimal
			"Carteira",;						//Titulo
			"Portafolio",;			   			//Titulo SPA
			"Portfolio",;			    		//Titulo ENG
			"Carteira",;						//Descricao
			"Portafolio",;				 		//Descricao SPA
			"Portfolio",;						//Descricao ENG
			"@!",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","","","N","A",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */

if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif
aAdd(aSX3,{ "SA6",;								//Arquivo
    		cPos,;								//Ordem
			"A6_TIPOCAR",;						//Campo
			"N",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Tipo Carteira",;					//Titulo
			"Tipo Portafolio",;					//Titulo SPA
			"Portfolio Type",;			    	//Titulo ENG
			"Tipo Carteira",;					//Descricao
			"Tipo Portafolio",;					//Descricao SPA
			"Portfolio Type",;					//Descricao ENG
			"@!",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","","","N","A",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */

if cPos >= "99"
	if SubStr(cPos,2,1) == "9"
		cPos := soma1(SubStr(cPos,1,1))+"0"
	else
		cPos := soma1(cPos)
	endif
else
	cPos := soma1(cPos)
	cPos := StrZero(val(cPos), 2)
endif
aAdd(aSX3,{ "SA6",;								//Arquivo
    		cPos,;								//Ordem
			"A6_CODCED",;						//Campo
			"C",;								//Tipo
			20,;								//Tamanho
			0,;									//Decimal
			"Cod. Cedente",;					//Titulo
			"Cod. Cedente",;					//Titulo SPA
			"Id. Assignor",;			    	//Titulo ENG
			"Cod. Cedente",;					//Descricao
			"Cod. Cedente",;					//Descricao SPA
			"Id. Assignor",;					//Descricao ENG
			"@!",;								//Picture
			'',;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","","","N","A",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
		   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */

//incluindo campos para a tabela SEE
If cRMver > "11.82.01"  //@@ criação dos campos

	// Novos campos relacionados a Parametros de BAncos SEE
	// Verifica qual eh a ultima ordem para incluir o registro na proxima ordem
	cPos := ""
	SX3->( MsSeek( "SEE" ) )
	While SX3->( ! Eof() .And. Left( X3_ARQUIVO, 3 ) == "SEE" )
		cPos := SX3->X3_ORDEM
		SX3->( dbSkip() )
	Enddo 

	//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
	if cPos >= "99"
		if SubStr(cPos,2,1) == "9"
			cPos := soma1(SubStr(cPos,1,1))+"0"
		else
			cPos := soma1(cPos)
		endif
	else
		cPos := soma1(cPos)
		cPos := StrZero(val(cPos), 2)
	endif


	aAdd(aSX3,{ "SEE",;							//Arquivo
	    		cPos,;		  						//Ordem
				"EE_NUMCTR",;						//Campo
				"C",;								//Tipo
				15,;								//Tamanho
				0,;									//Decimal
				"Contrato",;						//Titulo
				"Contrato",;						//Titulo SPA
				"Contract",;		   				//Titulo ENG
				"Numero Inscricao",;				//Descricao
				"Número de contrato",;			//Descricao SPA
				"contract Number",;				//Descricao ENG
				"@!",;								//Picture
				'Vazio() .OR. ExistCPO("SE9",M->EE_NUMCTR + M->EE_CODIGO + M->EE_AGENCIA)',;//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"SE9",;							//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"","","","N","V",;				//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
				"R","","",;						//CONTEXT, OBRIGAT, VLDUSER
				"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
			   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
			   	
	
	//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
	if cPos >= "99"
		if SubStr(cPos,2,1) == "9"
			cPos := soma1(SubStr(cPos,1,1))+"0"
		else
			cPos := soma1(cPos)
		endif
	else
		cPos := soma1(cPos)
		cPos := StrZero(val(cPos), 2)
	endif


	aAdd(aSX3,{ "SEE",;							//Arquivo
	    		cPos,;		  						//Ordem
				"EE_TIPCART",;					//Campo
				"C",;								//Tipo
				2,;									//Tamanho
				0,;									//Decimal
				"Tipo Cart.",;					//Titulo
				"Tipo Cart.",;					//Titulo SPA
				"Type Bank P.",;		   			//Titulo ENG
				"Tipo da Carteira Bancaria",;	//Descricao
				"Tipo da Cartera Bancaria",;	//Descricao SPA
				"Type of Bank Portfolio",;		//Descricao ENG
				"@!",;								//Picture
				'',;								//VALID
				cUsadoOpc,;						//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
				"R","","",;						//CONTEXT, OBRIGAT, VLDUSER
				"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
			   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
			   	
			   	
			   	
	//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
	if cPos >= "99"
		if SubStr(cPos,2,1) == "9"
			cPos := soma1(SubStr(cPos,1,1))+"0"
		else
			cPos := soma1(cPos)
		endif
	else
		cPos := soma1(cPos)
		cPos := StrZero(val(cPos), 2)
	endif


	aAdd(aSX3,{ "SEE",;							//Arquivo
	    		cPos,;		  						//Ordem
				"EE_TPCOBRA",;					//Campo
				"C",;								//Tipo
				1,;									//Tamanho
				0,;									//Decimal
				"Tp. Cobrança",;					//Titulo
				"Tp. Cobro",;						//Titulo SPA
				"Tp. Billing",;		   			//Titulo ENG
				"Tipo da cobrança",;				//Descricao
				"Tipo de Cobro",;			  		//Descricao SPA
				"Type of billing",;				//Descricao ENG
				"",;								//Picture
				'Pertence("12")',;				//VALID
				cUsadoOpc,;						//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservOpc,;						//RESERV
				"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
				"R","","",;						//CONTEXT, OBRIGAT, VLDUSER
				"1=Registrada;2=Não registrada",;//CBOX
				"1=Registrado;2=No registrado",;//CBOX SPA
				"1=Registred;2=Not registred",;	//CBOX ENG
			   	"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */
			   	

endIf

If ( cPaisLoc == "MEX" )

	// Verifica qual eh a ultima ordem para incluir o registro na proxima ordem
	cPos := ""
	SX3->( MsSeek( "SRA" ) )
	While SX3->( ! Eof() .And. Left( X3_ARQUIVO, 3 ) == "SRA" )
		cPos := SX3->X3_ORDEM
		SX3->( dbSkip() )
	Enddo                         
	
	//Faz tratamento para ordenar utilizando letras caso ja exista mais de 99 campos na tabela
	if cPos >= "99"
		if SubStr(cPos,2,1) == "9"
			cPos := soma1(SubStr(cPos,1,1))+"0"
		else
			cPos := soma1(cPos)
		endif
	else
		cPos := soma1(cPos)
		cPos := StrZero(val(cPos), 2)
	endif
	
	aAdd(aSX3,{ "SRA",;								//Arquivo
	    		cPos,;								//Ordem
				"RA_NROINT",;						//Campo
				"C",;								//Tipo
				15,;									//Tamanho
				0,;									//Decimal
				"Nro. Interno",;					//Titulo
				"Nro. Interno",;					//Titulo SPA
				"Internal number",;			    	//Titulo ENG
				"Nro. Interno",;			  		//Descricao
				"Nro. Interno",;			 		//Descricao SPA
				"Internal number",;			 		//Descricao ENG
				"@!",;								//Picture
				'',;								//VALID
				cUsadoOpc,;							//USADO
				"",;								//RELACAO
				"",;								//F3
				1,;									//NIVEL
				cReservNao,;						//RESERV
				"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
				"R","","",;							//CONTEXT, OBRIGAT, VLDUSER
				"","","",;			  				//CBOX, CBOX SPA, CBOX ENG
			   	"","","","","1","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME */                
EndIf

SX3->(DbSetOrder(2))
//Altera o tamanho do campo E1_NUMRA para 20 posicoes
if SX3->( dbSeek( "E1_NUMRA" ) ) .and. SX3->X3_TAMANHO <> 20
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 20
	SX3->( MsUnLock() )
endif

//Altera o tamanho do campo E1_HIST para 255 posicoes
if SX3->( dbSeek( "E1_HIST" ) ) .and. SX3->X3_TAMANHO < 255
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 255
	SX3->( MsUnLock() )
endif

//Altera o tamanho do campo E5_HIST para 255 posicoes
if SX3->( dbSeek( "E5_HISTOR" ) ) .and. SX3->X3_TAMANHO < 255
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 255
	SX3->( MsUnLock() )
endif

//Altera o tamanho do campo A1_END para 140 posicoes
if SX3->( dbSeek( "A1_END" ) ) .and. SX3->X3_TAMANHO < 140
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 140
	SX3->( MsUnLock() )
endif

//Altera o tamanho do campo A1_ENDCOB para 140 posicoes
if SX3->( dbSeek( "A1_ENDCOB" ) ) .and. SX3->X3_TAMANHO < 140
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 140
	SX3->( MsUnLock() )
endif

//Altera o tamanho do campo A1_ENDENT para 140 posicoes
if SX3->( dbSeek( "A1_ENDENT" ) ) .and. SX3->X3_TAMANHO < 140
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 140
	SX3->( MsUnLock() )
endif

//Altera o campo A6_EST para obrigatorio
if SX3->( dbSeek( "A6_EST" ) )
	RecLock("SX3",.F.)
	SX3->X3_USADO := cUsadoobr
	SX3->X3_RESERV := cReservObr	
	SX3->( MsUnLock() )
endif

//Altera o campo A1_BAIRRO para 30 posicoes (somente se menor que isso)
if SX3->( dbSeek( "A1_BAIRRO" ) ) .and. SX3->X3_TAMANHO < 30
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 30
	SX3->( MsUnLock() )
endif

//Altera o campo A6_BAIRRO para 30 posicoes (somente se menor que isso)
if SX3->( dbSeek( "A6_BAIRRO" ) ) .and. SX3->X3_TAMANHO < 30
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 30
	SX3->( MsUnLock() )
endif

//Altera o campo RA_BAIRRO para 30 posicoes (somente se menor que isso)
if SX3->( dbSeek( "RA_BAIRRO" ) ) .and. SX3->X3_TAMANHO < 30
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 30
	SX3->( MsUnLock() )
endif

//Altera o campo A1_BAIRROE para 30 posicoes (somente se menor que isso)
if SX3->( dbSeek( "A1_BAIRROE" ) ) .and. SX3->X3_TAMANHO < 30
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 30
	SX3->( MsUnLock() )
endif

//Corrige o pictVar da E1_PLNPAG
If SX3->( dbSeek( "E1_PLNPAG" ) ) .and. !Empty(SX3->X3_PICTVAR)
	RecLock("SX3",.F.)
	SX3->X3_PICTVAR := ""
	SX3->( MsUnLock() )
EndIf

//Altera o tamanho do campo E1_NUMRA para 20 posicoes
if SX3->( dbSeek( "E1_NUMBCO" ) ) .and. SX3->X3_TAMANHO <> 20
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 20
	SX3->( MsUnLock() )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//|Grava informacoes do array no banco de dados			|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			lAtu := .T.
		Else
			lAtu := .F.
		EndIf
		lSX3	:= .T.		
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,aSX3[i,1])			
		EndIf
		RecLock("SX3",lAtu)
		For j:=1 To Len(aSX3[i])
			If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	EndIf
Next i

if len(cAlias) > 1
	//Tira a ultima barra
	cAlias := SubStr(cAlias,1,len(cAlias)-1)
endif

If lSX3
	cTexto := STR0001 +CHR(13)+CHR(10)+"  - "+cAlias+CHR(13)+CHR(10)   //"Foram alteradas as estruturas de campos das seguintes tabelas: "
EndIf

Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCAtuSx6
Funcao para criacao/atualizacao de parametros. 

@author  Alberto Deviciente
@version P10
@since 	 17/06/08
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCAtuSx6(cEmp, cFil)
Local aFils		:= PxCFilSx6(SM0->M0_CODIGO)	//Array com as filiais a serem pesquisadas no SX6
Local cTexto    := ''							//String para msg ao fim do processo
Local lSx6      := .F.                      	//Verifica se houve atualizacao
Local aSx6      := {}							//Array que armazenara os indices
Local aEstrut   := {}				        	//Array com a estrutura da tabela SX6
Local i         := 0 							//Contador para laco
Local j         := 0 							//Contador para laco
Local lInclui 	:= .F.
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Renomeia o parametro MV_CLASSIS para MV_RMCLASS               ³
//³conforme a padronizacao de fontes da controladoria. - SIGA3286³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SX6')
SX6->(dbSetOrder(1))
For i := 1 to len(aFils)
	if SX6->(dbSeek(aFils[i]+"MV_CLASSIS"))
		RecLock("SX6",.F.)
		SX6->X6_VAR := "MV_RMCLASS"
		SX6->(msUnlock())
	endif
Next i
         
/*********************************************************************************************
Define estrutura do array
*********************************************************************************************/
aEstrut:= { "X6_FILIAL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1",;
			"X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2", "X6_CONTEUD","X6_CONTSPA", "X6_CONTENG",;
			"X6_PROPRI", "X6_PYME"}

/*********************************************************************************************
Define os dados do parametro
*********************************************************************************************/
aadd(aSx6,{"  ",;											//Filial
		"MV_RMCLASS",;										//Var
		"L",;                 								//Tipo	
		"Parametro de integracao Protheus x ClassisNet",; 	//Descric
		"Parámetro del integracion Protheus x ClassisNet",; //DscSpa
		"Integration parameter Protheus x ClassisNet",; 	//DscEng
		"",;												//Desc1
		"",;												//DscSpa1
		"",;												//DscEng1
		"",; 												//Desc2
		"",;												//DscSpa2
		"",;												//DscEng2
		".T.",;												//Conteud
		".T.",;												//ContSpa
		".T.",;												//ContEng
		"S",;												//Propri		
		"S"})												//Pyme

If cPaisLoc == "BRA" // Não foi contemplado o parâmetro de impostos para "PTG" e "COL"
	aadd(aSx6,{"  ",;											//Filial
			"MV_RMCLATX",;										//Var
			"L",;                 								//Tipo	
			"Parametro de integracao Protheus x ClassisNet",; 	//Descric
			"Parámetro del integracion Protheus x ClassisNet",; //DscSpa
			"Integration parameter Protheus x ClassisNet",; 	//DscEng
			"Habilita/Desabilita o controle de impostos",;		//Desc1
			"",;												//DscSpa1
			"",;												//DscEng1
			"no modulo FINANCEIRO - SIGAFIN",; 					//Desc2
			"",;												//DscSpa2
			"",;												//DscEng2
			".F.",;												//Conteud
			".F.",;												//ContSpa
			".F.",;												//ContEng
			"S",;												//Propri		
			"N"})												//Pyme
EndIf
		
aadd(aSx6,{"  ",;											//Filial
		"MV_ACSEMAN",;										//Var
		"N",;                 								//Tipo
		"Numero de semanas do mes considerado para calculo",;//Descric
		"N. de semanas de los meses considerados para el cálculo ",;//DscSpa
		"Number of weeks of months considered for calculation",;//DscEng
		" da quantidade de horas mensal trabalhadas.",;		//Desc1
		" la cantidad de horas mensuales trabajadas.",;		//DscSpa1
		" the amount of monthly hours worked.",;	   		//DscEng1
		"",; 												//Desc2
		"",;												//DscSpa2
		"",;												//DscEng2
		"4.5",;												//Conteud
		"4.5",;												//ContSpa
		"4.5",;												//ContEng
		"S",;												//Propri		
		"S"})												//Pyme
		
aadd(aSx6,{"  ",;											//Filial
		"MV_GPCFUPR",;										//Var
		"C",;                 								//Tipo
		"Quais categorias de funcionario podem ser ",; 		//Descric
		"¿Qué categorías de los empleados puede ser",; 		//DscSpa
		"Which categories of employees can be",; 	   		//DscEng
		"eventualmente considerada como professor  ",;		//Desc1
		"tiempo considerado como un maestro",;	  			//DscSpa1
		"eventually considered as a teacher",;	   			//DscEng1
		"",; 												//Desc2
		"",;												//DscSpa2
		"",;												//DscEng2
		"",;												//Conteud
		"",;												//ContSpa
		"",;												//ContEng
		"S",;												//Propri		
		"S"})												//Pyme
		
aadd(aSx6,{"  ",;											//Filial 
		"MV_GPRMCME",;										//Var
		"L",;                 								//Tipo
		"Calcula horas trabalhadas para o professor",; 		//Descric
		"Calcula las horas trabajadas por el maestro",;		//DscSpa
		"Calculates hours worked for the teacher",;   		//DscEng
		"no periodo mensal fechado.",;						//Desc1
		"en el período mensual cerrado",;		  			//DscSpa1
		"in the monthly period closed",;		   			//DscEng1
		"",; 												//Desc2
		"",;												//DscSpa2
		"",;												//DscEng2
		".F.",;												//Conteud
		".F.",;												//ContSpa
		".F.",;												//ContEng
		"S",;												//Propri		
		"S"})												//Pyme
		
aadd(aSx6,{"  ",;											//Filial
		"MV_FNTIMER",;										//Var
		"N",;                 								//Tipo
		"Tempo de intervalo (em minutos) para atualizacao",;//Descric
		"Intervalo de tiempo (en minutos) para actualizar",;//DscSpa
		"Time interval (in minutes) to update",;			//DscEng
		"da tela de Monitor de Transacoes da Integracao ",;	//Desc1
		"operación de pantalla de Integración",;   			//DscSpa1
		"screen transaction-Integration",;					//DscEng1
		"Protheus x RM ClassisNet",;						//Desc2
		"Protheus x RM ClassisNet",;						//DscSpa2
		"Protheus x RM ClassisNet",;						//DscEng2
		"1",;												//Conteud
		"1",;												//ContSpa
		"1",;												//ContEng
		"S",;												//Propri		
		"S"})												//Pyme 
		
				
aadd(aSx6,{"  ",;											//Filial
		"MV_FINSERC",;										//Var
		"C",;                 								//Tipo
		"Codigo de Servico das novas parcelas geradas a",; 	//Descric
		"Código de servicio de las nuevas parcelas generadas",;	//DscSpa
		"Service Code of the new plots generated",;    		//DscEng
		"partir da negociacao FINA460.				   ",;	//Desc1
		"parte de la negociación FINA460.			   ",;	//DscSpa1
		"part of the negotiation FINA460.			   ",;  //DscEng1
		"Integracao Protheus x RM ClassisNet"			,; 	//Desc2
		"Integracao Protheus x RM ClassisNet"			,;	//DscSpa2
		"Integracao Protheus x RM ClassisNet"			,;	//DscEng2
		"000",;												//Conteud
		"000",;												//ContSpa
		"000",;												//ContEng
		"S",;												//Propri		
		"S"})												//Pyme
		
aadd(aSx6,{"  ",;											//Filial
		"MV_RMCODRS",;										//Var
		"L",;                 								//Tipo	
		"Integracao Protheus x ClassisNet",; 				//Descric
		"Integracion Protheus x ClassisNet",; 				//DscSpa
		"Integration Protheus x ClassisNet",; 				//DscEng
		"Utiliza numeracao sequecial no cod cliente",;		//Desc1
   		"Usar la numeración de los clientes sequecial",;	//DscSpa1
		"Use numbering sequecial in id customer",;			//DscEng1
		"",; 												//Desc2
		"",;												//DscSpa2
		"",;												//DscEng2
		".T.",;												//Conteud
		".T.",;												//ContSpa
		".T.",;												//ContEng
		"S",;												//Propri		
		"S"})												//Pyme

aadd(aSx6,{"  ",;											//Filial
		"MV_CLIOPCR",;										//Var
		"C",;                 								//Tipo	
		"Integracao Protheus x ClassisNet",; 				//Descric
		"Integracion Protheus x ClassisNet",; 				//DscSpa
		"Integration Protheus x ClassisNet",; 				//DscEng
		"Campo onde informa se o cliente e uma operadora",;		//Desc1
   		"",;													//DscSpa1
		"",;													//DscEng1
		" de cartao de credito",; 								//Desc2
		"",;												//DscSpa2
		"",;												//DscEng2
		"",;												//Conteud
		"",;												//ContSpa
		"",;												//ContEng
		"S",;												//Propri		
		"S"})												//Pyme
		
aadd(aSx6,{"  ",;											//Filial
		"MV_CLSCLI",;										//Var
		"L",;                 							//Tipo	
		"Ativa Cadastro de Cliente no Protheus",; 	//Descric
		"",; 												//DscSpa
		"",; 												//DscEng
		"para a RM",;										//Desc1
   		"",;												//DscSpa1
		"",;												//DscEng1
		"",; 												//Desc2
		"",;												//DscSpa2
		"",;												//DscEng2
		"",;												//Conteud
		"",;												//ContSpa
		"",;												//ContEng
		"S",;												//Propri		
		"S"})												//Pyme
		
aadd(aSx6,{"  ",;											//Filial
		"MV_COMPEMP",;										//Var
		"L",;                 							//Tipo	
		"Se a gestão de empresas esta ativa para",; 	//Descric
		"",; 												//DscSpa
		"",; 												//DscEng
		"integração Totvs Educacional X Protheus",;										//Desc1
   		"",;												//DscSpa1
		"",;												//DscEng1
		"",; 												//Desc2
		"",;												//DscSpa2
		"",;												//DscEng2
		".F.",;												//Conteud
		".F.",;												//ContSpa
		".F.",;												//ContEng
		"S",;												//Propri		
		"S"})												//Pyme

aadd(aSx6,{"  ",;											//Filial
		"MV_RMPERAT",;										//Var
		"L",;                 							//Tipo	
		"Define o uso do Periodo Letivo atual configurado n",; 	//Descric
		"",; 												//DscSpa
		"",; 												//DscEng
		"o RM para criacao dos novos contratos gerados pela",;	//Desc1
   		"",;												//DscSpa1
		"",;												//DscEng1
		" liquidacao quando integrado com a RM             ",;	//Desc2
		"",;												//DscSpa2
		"",;												//DscEng2
		".F.",;											//Conteud
		".F.",;											//ContSpa
		".F.",;											//ContEng
		"S",;												//Propri		
		"S"})												//Pyme		
		
		

/*********************************************************************************************
Grava as informacoes do array na tabela six
*********************************************************************************************/
ProcRegua(Len(aSx6))

dbSelectArea("SX6")
SX6->(DbSetOrder(1))	

For i:= 1 To Len(aSx6)
	If DbSeek("  "+aSx6[i,2]) .or. DbSeek(cFil+aSx6[i,2])
		RecLock("SX6",.F.)
		lInclui := .F.
	Else
		RecLock("SX6",.T.)
		lInclui := .T.
	EndIf
	
	aAdd(aArqUpd,aSx6[i,1])
	lSx6 := .T.
	For j:=1 To Len(aSx6[i])
		if lInclui .or. !(aEstrut[j] $ "X6_FILIAL|X6_CONTEUD|X6_CONTSPA|X6_CONTENG") //Nao altera os campos jah configurados pelo usuario
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSx6[i,j])
			EndIf
		endif
	Next j
	dbCommit()        
	MsUnLock()
	cTexto  += " "+aSx6[i][2]+" /"
Next i

If lSx6
	cTexto := SubStr(cTexto,1,len(cTexto)-1)
	cTexto := CHR(13)+CHR(10)+ STR0002 +CHR(13)+CHR(10)+"  -"+cTexto+CHR(13)+CHR(10) //"Parametro(s) Criado(s)/Atualizado(s): "
EndIf

Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCAtuSx6
Funcao para criacao/atualizacao das consultas padrao.  

@author  Alberto Deviciente
@version P10
@since 	 17/06/08
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCAtuSxB()
Local cTexto    := ''						//String para msg ao fim do processo
Local lSXB      := .F.                      //Verifica se houve atualizacao
Local aSXB      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SXB
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define estrutura do array³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= {"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM", "XB_WCONTEM"}

//Cpnsulta padrao Personalizada das Atividades
aAdd(aSXB,{	"INT","1","01","RE",;				// ALIAS, TIPO, SEQ, COLUNA
			"Integracao Atividades",; 			// DESCRI
			"Actividades ntegracáo",;  			// DESC SPA
			"Integration Activities",;  		// DESC ENG
			"SX5", "" })						// CONTEM, WCONTEM

aAdd(aSXB,{	"INT","2","01","01",;				// ALIAS, TIPO, SEQ, COLUNA
			" ",;								// DESCRI
			" ",;								// DESC SPA
			" ",;								// DESC ENG
			"IntSxbAtiv()", "" })				// CONTEM, WCONTEM

aAdd(aSXB,{	"INT","5","01"," ",;				// ALIAS, TIPO, SEQ, COLUNA
			"Periodo letivo",;					// DESCRI
			"Periodo de la escuela",;			// DESC SPA
			"Period school",;					// DESC ENG
			"TRBRETATV->TRB_RETID", "" })		// CONTEM, WCONTEM


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consulta padrao Personalizada de Tipos de Curso (Contexto)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSXB,{	"RM1","1","01","RE",;				// ALIAS, TIPO, SEQ, COLUNA
			"Integracao Tipo Curso",; 			// DESCRI
			"Actividades Tipo Curso",;  		// DESC SPA
			"Integration Course Type",;  		// DESC ENG
			"SX5", "" })						// CONTEM, WCONTEM

aAdd(aSXB,{	"RM1","2","01","01",;				// ALIAS, TIPO, SEQ, COLUNA
			" ",;								// DESCRI
			" ",;								// DESC SPA
			" ",;								// DESC ENG
			"GPM810Sxb2()", "" })				// CONTEM, WCONTEM

aAdd(aSXB,{	"RM1","5","01"," ",;				// ALIAS, TIPO, SEQ, COLUNA
			"Tipo Curso",;						// DESCRI
			"Tipo Curso",;						// DESC SPA
			"Course Type",;						// DESC ENG
			"TRBRETCXT->TRB_RET", "" })			// CONTEM, WCONTEM
			

dbSelectArea("SXB")
SXB->(dbSetOrder(1)) //XB_ALIAS+XB_TIPO+XB_SEQ	
For i := 1 To Len(aSXB)
	If !dbSeek(Padr(aSXB[i,1],6)+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	EndIf
	
	lSxB := .T.             
	For j:=1 To Len(aSXB[i])
		If FieldPos(aEstrut[j]) > 0
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	MsUnLock()
	if !(aSXB[i][1] $ cTexto)
		cTexto += aSXB[i][1]+"/"
	endif
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera a consulta padrao SYA, removendo a opcao de "Permitir a Inclusao" na mesma³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SXB")
SXB->(dbSetOrder(1))
If SXB->(dbSeek(Padr("SYA",Len(SXB->XB_ALIAS)) + "3" + "01"))
	RecLock('SXB',.F.)
	SXB->(dbDelete())
	SXB->(msUnlock())
EndIf


if len(cTexto) > 1
	//Tira a ultima barra
	cTexto := SubStr(cTexto,1,len(cTexto)-1)
endif

If lSXB
	cTexto := STR0003 +Chr(13)+Chr(10)+"  - "+cTexto+Chr(13)+Chr(10) //"Consulta(s) criada(s)/atualizada(s): "
EndIf

Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCAtuSx6
Elimina dados do dicionario antes da atualizacao  

@author  Alberto Deviciente
@version P10
@since 	 17/06/08
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCLimpSX()
Local i
Local aDelSXB	:= {} //Exemplo: {"JAR"}
Local aDelSX3	:= {"RO_ITEMCTB", "RO_CLASSVL", "RC_ITEMCTB", "RC_CLASSVL", "A1_ORIGEM", "E1_IDLAN", "E1_MULTDIA", "E1_IDAPLIC", "E1_VLBOLP", "E1_SERVICO", "E1_IDBOLET", "E1_NUMINSC", "E1_PROCEL", "A6_CODCXA", "A6_CARTEIR", "A6_TIPOCAR", "A6_CODCED"}

SXB->( dbSetOrder(1) )
for i := 1 to len( aDelSXB )
	while SXB->( dbSeek( aDelSXB[i] ) )
		RecLock( "SXB", .F. )
		SXB->( dbDelete() )
		SXB->( msUnlock() )
	end
next i

SX3->( dbSetOrder(2) )
for i := 1 to len( aDelSX3 )
	if SX3->( dbSeek( aDelSX3[i] ) )  
		RecLock( "SX3", .F. )
		SX3->( dbDelete() )
		SX3->( msUnlock() )
	endif
next i

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCTrORA
Criação de Triggers do tipo "exclusiva) para cada empresa. Para Banco de Dados ORACLE   

@author  Alberto Deviciente
@version P10
@since 	 17/06/08
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCTrORA(cEmpresa1, cFilial1)  
Local cSQL 		:= ""
Local aRet 		:= {}

cSQL := "create or replace trigger TR_SX5"+cEmpresa1+"0"
cSQL += Chr(10) + "	after insert or delete or update"
cSQL += Chr(10) + "  on SX5"+cEmpresa1+"0"
cSQL += Chr(10) + "  REFERENCING OLD AS OLD NEW AS NEW "
cSQL += Chr(10) + "  FOR EACH ROW"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 11/07/2008"
cSQL += Chr(10) + "-- Description:	Trigger - É disparada na inclusao, alteracao e exclusao "
cSQL += Chr(10) + "--              de registros na tabela SX5. (05=Tipos de Documentos; FF=Titulacao do Professor)"
cSQL += Chr(10) + "--              "
cSQL += Chr(10) + "--              Chama a procedure para replicar a manutencao nas tabelas do CLASSIS.NET (RM)"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "--Declaracao de Variaveis"
cSQL += Chr(10) + "declare"
cSQL += Chr(10) + "Pragma Autonomous_Transaction;"
cSQL += Chr(10) + "v_cEmpresa	 varchar2(2);"
cSQL += Chr(10) + "v_cFilial	 varchar2(2);"
cSQL += Chr(10) + "v_cTabelaOld	 varchar2(2);"
cSQL += Chr(10) + "v_cTabelaNew	 varchar2(2);"
cSQL += Chr(10) + "v_cChaveOld	 varchar2(6);"
cSQL += Chr(10) + "v_cChaveNew	 varchar2(6);"
cSQL += Chr(10) + "v_cDescriOld	 varchar2(55);"
cSQL += Chr(10) + "v_cDescriNew	 varchar2(55);"
cSQL += Chr(10) + "v_cDeletNew	 varchar2(1);"
cSQL += Chr(10) + "v_cOperacao	 varchar2(1);"
cSQL += Chr(10) + "v_cX5Chave    varchar2(6);"
cSQL += Chr(10) + "v_nPAGREC     int;"
cSQL += Chr(10) + "v_nEDEVOLUCAO int;"
cSQL += Chr(10) + "v_cTabSX5     varchar2(2);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "	--Inicializacao de variavel"
cSQL += Chr(10) + "	v_cEmpresa := '"+cEmpresa1+"'; --Codigo da empresa em questao"
cSQL += Chr(10) + "	v_cTabSX5 := '  ';"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "	v_cTabelaOld := :OLD.X5_TABELA;"
cSQL += Chr(10) + "	v_cChaveOld  := :OLD.X5_CHAVE;"
cSQL += Chr(10) + "	v_cDescriOld := :OLD.X5_DESCRI;"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "  v_cFilial    := :NEW.X5_FILIAL;"
cSQL += Chr(10) + "  v_cTabelaNew := :NEW.X5_TABELA;"
cSQL += Chr(10) + "  v_cChaveNew  := :NEW.X5_CHAVE;"
cSQL += Chr(10) + "  v_cDescriNew := :NEW.X5_DESCRI;"
cSQL += Chr(10) + "  v_cDeletNew  := :NEW.D_E_L_E_T_;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	if v_cTabelaOld = '05' or v_cTabelaNew = '05' then --Verifica se a manutenção foi feita na tabela de (Tipos de Documentos)"
cSQL += Chr(10) + "			v_cTabSX5	 := '05';"
cSQL += Chr(10) + "			v_nPAGREC	 := 1;"
cSQL += Chr(10) + "			v_nEDEVOLUCAO := 0;"
cSQL += Chr(10) + "			v_cX5Chave	 := v_cChaveNew;"
cSQL += Chr(10) + "	elsif v_cTabelaOld = 'FF' or v_cTabelaNew = 'FF' then --Verifica se a manutenção foi feita na tabela de (Titulacao do Professor)"
cSQL += Chr(10) + "			v_cTabSX5	 := 'FF';"
cSQL += Chr(10) + "			v_cX5Chave	 := v_cChaveNew;"
cSQL += Chr(10) + "  end if;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	if v_cTabSX5 in ('05', 'FF') then --05=Tipos de Documentos; FF=Titulacao do Professor"
cSQL += Chr(10) + "  	/* Verifica o tipo de operacao que foi efetuado (Insercao, atualizacao, delecao) */"
cSQL += Chr(10) + "  	if (v_cDeletNew = '*') or (v_cTabelaOld = v_cTabSX5 and v_cTabelaNew != v_cTabSX5) then"
cSQL += Chr(10) + "  			v_cOperacao := 'D'; --Exclusao"
cSQL += Chr(10) + "  	elsif (v_cChaveOld != v_cChaveNew) or (v_cDescriOld != v_cDescriNew) then"
cSQL += Chr(10) + "  			v_cOperacao := 'U'; --Atualizacao"
cSQL += Chr(10) + "  	else"
cSQL += Chr(10) + "  			v_cOperacao := 'I'; --Inclusao"
cSQL += Chr(10) + "  	end if;"
cSQL += Chr(10) + "  	"
cSQL += Chr(10) + "    --Verifica qual Procedure sera executada"
cSQL += Chr(10) + "		if v_cTabSX5 = '05' then --05=Tipos de Documentos"
cSQL += Chr(10) + "				/* Executa a Procedure para manutencao dos dados na tabela FTDO (Tipos de Documentos) */"
cSQL += Chr(10) + "				pr_TiposDocumentos(v_cOperacao, v_cEmpresa, v_cFilial, v_cChaveOld, v_cX5Chave, v_cDescriOld, v_cDescriNew, v_nPAGREC, v_nEDEVOLUCAO);"
cSQL += Chr(10) + "        COMMIT;"
cSQL += Chr(10) + "		elsif v_cTabSX5 = 'FF' then --FF=Titulacao do Professor"
cSQL += Chr(10) + "				/* Executa a Procedure para manutencao dos dados na tabela STITULACAO (Titulacao) */"
cSQL += Chr(10) + "				pr_Titulacao(v_cOperacao, v_cEmpresa, v_cFilial, v_cChaveOld, v_cX5Chave, v_cDescriOld, v_cDescriNew);"
cSQL += Chr(10) + "        COMMIT;"
cSQL += Chr(10) + "    end if;"
cSQL += Chr(10) + "	end if;"
cSQL += Chr(10) + "end TR_SX5"+cEmpresa1+"0;"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografa a procedure³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := PxCCripOra(cSql)
ClsSqlApply("TR_SX5"+cEmpresa1+"0",cSQL,PROC)

Return aRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCTrUnORA
Criação de Triggers do tipo "comparilhada" (nao carrega empresa). Para Banco de Dados ORACLE   

@author  Alberto Deviciente
@version P10
@since 	 17/07/08
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCTrUnORA()
Local cSQL 		:= ""
Local aRet 		:= {}

cSQL := "create or replace trigger INT_CLIENTE_bi "
cSQL += Chr(10) + "before insert or update on INT_CLIENTE"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Karen Honda"
cSQL += Chr(10) + "-- Create date: 25/02/2009"
cSQL += Chr(10) + "-- Description:	Criação de trigger e package para a tabela INT_CLIENTE no oracle "
cSQL += Chr(10) + "--             	Devido problema de não permitir a atualização na propria tabela chamando pela trigger "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin "
cSQL += Chr(10) + "INT_CLIENTE_pkg.newRows := INT_CLIENTE_pkg.empty; "
cSQL += Chr(10) + "end;"
//Criptografa a trigger
cSql := PxCCripOra(cSql)
ClsSqlApply("INT_CLIENTE_bi",cSQL,TRIGGER)

cSQL := "create or replace trigger INT_CLIENTE_aifer "
cSQL += Chr(10) + "after insert or update on INT_CLIENTE for each row "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Karen Honda"
cSQL += Chr(10) + "-- Create date: 25/02/2009"
cSQL += Chr(10) + "-- Description:	Criação de trigger e package para a tabela INT_CLIENTE no oracle "
cSQL += Chr(10) + "--             	Devido problema de não permitir a atualização na propria tabela chamando pela trigger "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin "
cSQL += Chr(10) + "INT_CLIENTE_pkg.newRows( INT_CLIENTE_pkg.newRows.count+1 ).rid := :new.rowid;  "
cSQL += Chr(10) + "end; "
//Criptografa a trigger
cSql := PxCCripOra(cSql)
ClsSqlApply("TR_SX5000",cSQL,TRIGGER)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a criação da Trigger TR_Cliente                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "create or replace trigger TR_Cliente"
cSQL += Chr(10) + "       after insert or update"
cSQL += Chr(10) + "       on INT_CLIENTE"
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 10/07/2008"
cSQL += Chr(10) + "-- Description:	Trigger disparada na insercao efetuada pelo RM (CLASSIS.NET)"
cSQL += Chr(10) + "--             	Chama a Procedure pr_Cliente para efetuar manutencao na tabela SA1 do Protheus"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "--Declaracao de Variaveis"
cSQL += Chr(10) + "declare"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "v_cOperacao varchar2(1);"
cSQL += Chr(10) + "v_nID int;"
cSQL += Chr(10) + "v_cEmpresa varchar2(2);"
cSQL += Chr(10) + "v_cA1_FILIAL varchar2(2);"
cSQL += Chr(10) + "v_cA1_COD varchar2("+ ClsTamX3("A1_COD") +");"
cSQL += Chr(10) + "v_cA1_LOJA varchar2(2);"
cSQL += Chr(10) + "v_cA1_NOME varchar2(40);"
cSQL += Chr(10) + "v_cA1_PESSOA varchar2(1);"
cSQL += Chr(10) + "v_cA1_NREDUZ varchar2(20);"
cSQL += Chr(10) + "v_cA1_END varchar2(140);"
cSQL += Chr(10) + "v_cA1_TIPO varchar2(1);"
cSQL += Chr(10) + "v_cA1_MUN varchar2("+ ClsTamX3("A1_MUN")+ ");"
If cPaisLoc == "MEX"
	cSQL += Chr(10) + "v_cA1_EST varchar2(5);"
	cSQL += Chr(10) + "v_cA1_ESTC varchar2(5);"
	cSQL += Chr(10) + "v_cA1_ESTE varchar2(5);"
Else // "BRA", "PTG", "COL"
	cSQL += Chr(10) + "v_cA1_EST varchar2(2);"
	cSQL += Chr(10) + "v_cA1_ESTC varchar2(2);"
	cSQL += Chr(10) + "v_cA1_ESTE varchar2(2);"
EndIf
cSQL += Chr(10) + "v_cA1_BAIRRO varchar2(30);"
cSQL += Chr(10) + "v_cA1_ESTADO varchar2(20);"
cSQL += Chr(10) + "v_cA1_CEP varchar2(9);"
cSQL += Chr(10) + "v_cA1_TEL varchar2(15);"
cSQL += Chr(10) + "v_cA1_TELEX varchar2(10);"
cSQL += Chr(10) + "v_cA1_FAX varchar2(15);"
cSQL += Chr(10) + "v_cA1_ENDCOB varchar2(140);"
cSQL += Chr(10) + "v_cA1_PAIS varchar2(3);"
cSQL += Chr(10) + "v_cA1_ENDENT varchar2(140);"
cSQL += Chr(10) + "v_cA1_CONTATO varchar2(15);"
cSQL += Chr(10) + "v_cA1_CGC varchar2(14);"
cSQL += Chr(10) + "v_cA1_INSCR varchar2(18);"
cSQL += Chr(10) + "v_cA1_INSCRM varchar2(18);"
cSQL += Chr(10) + "v_cA1_RG varchar2(15);"
cSQL += Chr(10) + "v_cA1_DTNASC varchar2(8);"
cSQL += Chr(10) + "v_cA1_BAIRROC varchar2(30);"
cSQL += Chr(10) + "v_cA1_CEPC varchar2(9);"
cSQL += Chr(10) + "v_cA1_MUNC varchar2(15);"
cSQL += Chr(10) + "v_cA1_BAIRROE varchar2(30);"
cSQL += Chr(10) + "v_cA1_CEPE varchar2(9);"
cSQL += Chr(10) + "v_cA1_MUNE varchar2(15);"
cSQL += Chr(10) + "v_cA1_EMAIL varchar2(30);"
cSQL += Chr(10) + "v_cA1_MSBLQL varchar2(1);"
cSQL += Chr(10) + "v_cA1_ORIGEM varchar2(6);"
cSQL += Chr(10) + "v_cmd varchar2(1000);"
cSQL += Chr(10) + "v_cStatusImport varchar2(1);"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES") 
	cSQL += Chr(10) + "v_cA1_NOMEPES varchar2(20);"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "v_cA1_NOMEMAT varchar2(20);"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "v_cA1_NOMEPAT varchar2(20);"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += Chr(10) + "v_cA1_CURP varchar2(18);"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "v_cA1_NROINT varchar2(18);"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "v_cA1_COD_MUN varchar2(5);"	
EndIf
cSQL += Chr(10) + "v_cGrupo varchar2(2);"
cSQL += Chr(10) + "v_cPRFilial varchar2(12);"
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "begin "
cSQL += Chr(10) + "  for i in 1 .. INT_CLIENTE_pkg.newRows.count loop "
cSQL += Chr(10) + " "  
cSQL += Chr(10) + "  SELECT"
cSQL += Chr(10) + "    CLI_CODIGO,"
cSQL += Chr(10) + "    CLI_FILIAL,"
cSQL += Chr(10) + "    CLI_STATUSIMPORT,"
cSQL += Chr(10) + "  	CLI_PROCIMPORT,"
cSQL += Chr(10) + "  	CLI_ID,"
cSQL += Chr(10) + "  	cast(CLI_COLIGADA as varchar2(1)),"
cSQL += Chr(10) + "  	'01',"
cSQL += Chr(10) + "  	CLI_NOME,"
cSQL += Chr(10) + "  	CLI_PESSOA,"
cSQL += Chr(10) + "  	CLI_NOMEFANTASIA,"
cSQL += Chr(10) + "  	CLI_ENDERECO,"
cSQL += Chr(10) + "  	'F', --F=Cons. Final"
cSQL += Chr(10) + "  	CLI_CIDADE,"
cSQL += Chr(10) + "  	CLI_ESTADO,"
cSQL += Chr(10) + "  	CLI_BAIRRO,"
cSQL += Chr(10) + "  	CLI_CEP,"
cSQL += Chr(10) + "  	CLI_TEL,"
cSQL += Chr(10) + "  	CLI_TELEX,"
cSQL += Chr(10) + "  	CLI_FAX,"
cSQL += Chr(10) + "  	CLI_ENDCOB,"
cSQL += Chr(10) + "  	CLI_IDPAIS,"
cSQL += Chr(10) + "  	CLI_ENDENTREGA,"
cSQL += Chr(10) + "  	CLI_CONTATO,"
cSQL += Chr(10) + "  	CLI_CGC,"
cSQL += Chr(10) + "  	CLI_INSCESTADUAL,"
cSQL += Chr(10) + "  	CLI_INSCMUNICIPAL,"
cSQL += Chr(10) + "  	CLI_RG,"
cSQL += Chr(10) + "  	TO_CHAR(CLI_DTNASC,'YYYYMMDD'),"
cSQL += Chr(10) + "  	CLI_BAIRROCOB,"
cSQL += Chr(10) + "  	CLI_CEPCOB,"
cSQL += Chr(10) + "  	CLI_CIDADECOB,"
cSQL += Chr(10) + "  	CLI_ESTCOB,"
cSQL += Chr(10) + "  	CLI_BAIRROENTR,"
cSQL += Chr(10) + "  	CLI_CEPENTR,"
cSQL += Chr(10) + "  	CLI_CIDADEENTR,"
cSQL += Chr(10) + "  	CLI_ESTENTR,"
cSQL += Chr(10) + "  	CLI_EMAIL,"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES")
	cSQL += Chr(10) + "  	CLI_PRIMEIRONOME,"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "  	CLI_SOBRENOMEMAE,"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "  	CLI_SOBRENOMEPAI,"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += Chr(10) + "  	CLI_CURP,"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "  	CLI_NROINT,"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "  	CLI_CODMUN,"
EndIf
cSQL += Chr(10) + "  	CLI_ATIVO,"
cSQL += Chr(10) + "  	CLI_ROTGRAVA, --S=Para indica que o cliente é originário do Classis.NET "
cSQL += Chr(10) + "		CLI_GRUPO,"
cSQL += Chr(10) + "		CLI_PRFILIAL"
cSQL += Chr(10) + "  into"
cSQL += Chr(10) + "		v_cA1_COD,	"
cSQL += Chr(10) + "		v_cA1_FILIAL,"
cSQL += Chr(10) + "		v_cStatusImport,"
cSQL += Chr(10) + "		v_cOperacao,"
cSQL += Chr(10) + "  	v_nID,"
cSQL += Chr(10) + "  	v_cEmpresa,"
cSQL += Chr(10) + "  	v_cA1_LOJA,"
cSQL += Chr(10) + "  	v_cA1_NOME,"
cSQL += Chr(10) + "		v_cA1_PESSOA,"
cSQL += Chr(10) + "  	v_cA1_NREDUZ,"
cSQL += Chr(10) + "		v_cA1_END,"
cSQL += Chr(10) + "		v_cA1_TIPO,"
cSQL += Chr(10) + "		v_cA1_MUN,"
cSQL += Chr(10) + "		v_cA1_EST, "
cSQL += Chr(10) + "		v_cA1_BAIRRO,"
cSQL += Chr(10) + "		v_cA1_CEP,"
cSQL += Chr(10) + "		v_cA1_TEL,"
cSQL += Chr(10) + "		v_cA1_TELEX,"
cSQL += Chr(10) + "		v_cA1_FAX,"
cSQL += Chr(10) + "		v_cA1_ENDCOB,"
cSQL += Chr(10) + "		v_cA1_PAIS,"
cSQL += Chr(10) + "		v_cA1_ENDENT,"
cSQL += Chr(10) + "		v_cA1_CONTATO,"
cSQL += Chr(10) + "		v_cA1_CGC,"
cSQL += Chr(10) + "		v_cA1_INSCR,"
cSQL += Chr(10) + "		v_cA1_INSCRM,"
cSQL += Chr(10) + "		v_cA1_RG,"
cSQL += Chr(10) + "		v_cA1_DTNASC,"
cSQL += Chr(10) + "		v_cA1_BAIRROC,"
cSQL += Chr(10) + "		v_cA1_CEPC,"
cSQL += Chr(10) + "		v_cA1_MUNC,"
cSQL += Chr(10) + "		v_cA1_ESTC,"
cSQL += Chr(10) + "		v_cA1_BAIRROE,"
cSQL += Chr(10) + "		v_cA1_CEPE,"
cSQL += Chr(10) + "		v_cA1_MUNE,"
cSQL += Chr(10) + "		v_cA1_ESTE,"
cSQL += Chr(10) + "		v_cA1_EMAIL,"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES") 
	cSQL += Chr(10) + "		v_cA1_NOMEPES,"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "		v_cA1_NOMEMAT,"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "		v_cA1_NOMEPAT,"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")                                         
	cSQL += Chr(10) + "		v_cA1_CURP,"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "		v_cA1_NROINT,"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "		v_cA1_COD_MUN,"
EndIf
cSQL += Chr(10) + "		v_cA1_MSBLQL,"
cSQL += Chr(10) + "		v_cA1_ORIGEM, "
cSQL += Chr(10) + "		v_cGrupo, "
cSQL += Chr(10) + "		v_cPRFilial"
cSQL += Chr(10) + "  from INT_CLIENTE where rowid = INT_CLIENTE_pkg.newRows(i).rid ; "
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "--Converte o v_cA1_MSBLQL pois no RM é o inverso do Protheus."
cSQL += Chr(10) + "v_cA1_MSBLQL := (case v_cA1_MSBLQL when '1' then '2' else '1' end); "
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "	--Verifica se o codigo do cliente nao eh (zero)"
cSQL += Chr(10) + "	--Este tratamento foi colocado porque qdo. o cliente eh incluido no CLASSIS (RM)"
cSQL += Chr(10) + "	--eh feito primeiro INSERT com o codigo zero e depois UPDATE com o codigo correto, entao"
cSQL += Chr(10) + "	--a trigger somente ira processar qdo. o codigo o cliente nao for zero"
cSQL += Chr(10) + "	--O mesmo tratamento tambem foi feito pra filial que eh gravada primeiramente como '-1' e depois eh atualizada"
cSQL += Chr(10) + "	if ( (v_cA1_FILIAL != '-1') ) and (v_cStatusImport = '1') then"
cSQL += Chr(10) + " "      
cSQL += Chr(10) + "		v_cEmpresa := LPAD(v_cEmpresa,2,'0');"
cSQL += Chr(10) + " "      
cSQL += Chr(10) + "		--Busca a descricao do estado"
cSQL += Chr(10) + "		if  (v_cGrupo IS NULL)  then"
cSQL += Chr(10) + "			v_cmd := 'select X5_DESCRI from SX5'||v_cEmpresa||'0 where X5_TABELA = ''12'' and X5_CHAVE = '''||v_cA1_EST||''' and D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd INTO v_cA1_ESTADO;"
cSQL += Chr(10) + "		Else"
cSQL += Chr(10) + "			v_cmd := 'select X5_DESCRI from SX5'||v_cGrupo||'0 where X5_TABELA = ''12'' and X5_CHAVE = '''||v_cA1_EST||''' and D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd INTO v_cA1_ESTADO;"
cSQL += Chr(10) + "		END IF;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "		--valida se o cliente foi incluido pelo protheus"
cSQL += Chr(10) + "		if  (v_cA1_ORIGEM = 'S')  || (v_cA1_ORIGEM = 'SINCRO') then"  
cSQL += Chr(10) + "			/* Executa Procedure para efetuar manutencao na tabela SA1 */"
cSQL += Chr(10) + "			pr_Cliente(v_cOperacao,v_nID,v_cEmpresa,v_cA1_FILIAL,v_cA1_COD,v_cA1_LOJA,v_cA1_NOME,v_cA1_PESSOA,v_cA1_NREDUZ,v_cA1_END,v_cA1_TIPO,v_cA1_MUN,"
cSQL += Chr(10) + "						v_cA1_EST,v_cA1_ESTC,v_cA1_ESTE,v_cA1_BAIRRO,v_cA1_ESTADO,v_cA1_CEP,v_cA1_TEL,v_cA1_TELEX,v_cA1_FAX,v_cA1_ENDCOB,v_cA1_PAIS,v_cA1_ENDENT,"
cSQL += Chr(10) + "						v_cA1_CONTATO,v_cA1_CGC,v_cA1_INSCR,v_cA1_INSCRM,v_cA1_RG,v_cA1_DTNASC,v_cA1_BAIRROC,v_cA1_CEPC,v_cA1_MUNC,v_cA1_BAIRROE,v_cA1_CEPE,"
cSQL += Chr(10) + "						v_cA1_MUNE,v_cA1_EMAIL,v_cA1_MSBLQL,v_cA1_ORIGEM
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES") 
	cSQL += ","
	cSQL += Chr(10) + "					v_cA1_NOMEPES"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += ","
	cSQL += Chr(10) + "					v_cA1_NOMEMAT"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += ","
	cSQL += Chr(10) + "					v_cA1_NOMEPAT"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += ","
	cSQL += Chr(10) + "					v_cA1_CURP"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += ","
	cSQL += Chr(10) + "					v_cA1_NROINT"
EndIf
If ClsVersion("CLI_CODMUN") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CODMUN")
    cSQL += ","
    cSQL += Chr(10) + "                 v_cA1_COD_MUN"
EndIf
cSQL += ",v_cGrupo,v_cPRFilial);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "		end if;"  	  
cSQL += Chr(10) + "	end if;"
cSQL += Chr(10) + "end loop; "
cSQL += Chr(10) + "    "
cSQL += Chr(10) + "end TR_Cliente;"
//Criptografa a trigger
cSql := PxCCripOra(cSql)
ClsSqlApply("TR_CLIENTE",cSQL,TRIGGER)
           
cSQL := "create or replace trigger INT_TITULO_bi "
cSQL += Chr(10) + "before insert or update on INT_TITULO"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Karen Honda"
cSQL += Chr(10) + "-- Create date: 25/02/2009"
cSQL += Chr(10) + "-- Description:	Criação de trigger e package para a tabela INT_TITULO no oracle "
cSQL += Chr(10) + "--             	Devido problema de não permitir a atualização na propria tabela chamando pela trigger "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin "
cSQL += Chr(10) + "INT_TITULO_pkg.newRows := INT_TITULO_pkg.empty; "
cSQL += Chr(10) + "end;"
//Criptografa a trigger
cSql := PxCCripOra(cSql)
ClsSqlApply("INT_TITULO_bi",cSQL,TRIGGER)

cSQL := "create or replace trigger INT_TITULO_aifer "
cSQL += Chr(10) + "after insert or update on INT_TITULO for each row "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Karen Honda"
cSQL += Chr(10) + "-- Create date: 25/02/2009"
cSQL += Chr(10) + "-- Description:	Criação de trigger e package para a tabela INT_TITULO no oracle "
cSQL += Chr(10) + "--             	Devido problema de não permitir a atualização na propria tabela chamando pela trigger "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin "
cSQL += Chr(10) + "INT_TITULO_pkg.newRows( INT_TITULO_pkg.newRows.count+1 ).rid := :new.rowid; "
cSQL += Chr(10) + "end; "
//Criptografa a trigger
cSql := PxCCripOra(cSql)
ClsSqlApply("INT_TITULO_aifer",cSQL,TRIGGER)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a criação da Trigger TR_ContasReceber           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 10/07/2008"
cSQL += Chr(10) + "-- Description:	Trigger disparada na insercao efetuada pelo RM (CLASSIS.NET)"
cSQL += Chr(10) + "--             	Chama a Procedure pr_ContasReceber para efetuar manutencao na tabela SE1 do Protheus"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + 'CREATE OR REPLACE TRIGGER "TR_CONTASRECEBER"'
cSQL += Chr(10) + "       after insert or update"
cSQL += Chr(10) + "       on INT_TITULO"
cSQL += Chr(10)  
cSQL += Chr(10) + "    --Declaracao de Variaveis"
cSQL += Chr(10) + "    declare "
cSQL += Chr(10) 
cSQL += Chr(10) + "    v_cOperacao varchar2(1);"
cSQL += Chr(10) + "    v_nID int;"
cSQL += Chr(10) + "    v_cEmpresa varchar2(2);"
cSQL += Chr(10) + "    v_cE1_FILIAL varchar2(12);"
cSQL += Chr(10) + "    v_cE1_PREFIXO varchar2(3);"
cSQL += Chr(10) + "    v_cE1_NUM varchar2(9);"
cSQL += Chr(10) + "    v_cE1_NRDOC varchar2(23);"
cSQL += Chr(10) + "    v_nE1_IDLAN float;"
cSQL += Chr(10) + "    v_cE1_PARCELA varchar2(2);"
cSQL += Chr(10) + "    v_cE1_TIPO varchar2(3);"
cSQL += Chr(10) + "    v_cE1_NATUREZ varchar2(10);"
cSQL += Chr(10) + "    v_cE1_CLIENTE varchar2("+ ClsTamX3("A1_COD") +");"
cSQL += Chr(10) + "    v_cE1_LOJA varchar2(2);"
cSQL += Chr(10) + "    v_cE1_NOMCLI varchar2(20);"
cSQL += Chr(10) + "    v_cE1_EMISSAO varchar2(8);"
cSQL += Chr(10) + "    v_cE1_VENCTO varchar2(8);"
cSQL += Chr(10) + "    v_cE1_VENCREA varchar2(8);"
cSQL += Chr(10) + "    v_nE1_VALOR float;"
cSQL += Chr(10) + "    v_cE1_BAIXA varchar2(8);"
cSQL += Chr(10) + "    v_cE1_HIST varchar2(255);"
cSQL += Chr(10) + "    v_cE1_CCD varchar2(9);"
cSQL += Chr(10) + "    v_cE1_SITUACA varchar2(1);"
cSQL += Chr(10) + "    v_nE1_SALDO float;"
cSQL += Chr(10) + "    v_nE1_DESCONT float;"
cSQL += Chr(10) + "    v_nE1_MULTA float;"
cSQL += Chr(10) + "    v_nE1_MULTDIA float;"
cSQL += Chr(10) + "    v_nE1_JUROS float;"
cSQL += Chr(10) + "    v_nE1_VALLIQ float;"
cSQL += Chr(10) + "    v_cE1_VENCORI varchar2(8);"
cSQL += Chr(10) + "    v_nE1_VALJUR float;"
cSQL += Chr(10) + "    v_nE1_PORCJUR float;"
cSQL += Chr(10) + "    v_nE1_MOEDA float;"
cSQL += Chr(10) + "    v_nE1_VLCRUZ float;"
cSQL += Chr(10) + "    v_cE1_STATUS varchar2(1);"
cSQL += Chr(10) + "    v_cE1_ORIGEM varchar2(8);"
cSQL += Chr(10) + "    v_cE1_NUMRA varchar2(20);"
cSQL += Chr(10) + "    v_nE1_VLBOLSA float;"
cSQL += Chr(10) + "    v_nE1_IDAPLIC float;"
cSQL += Chr(10) + "    v_nE1_VLMULTA float;"
cSQL += Chr(10) + "    v_cTIT_STATUS varchar2(1);"
cSQL += Chr(10) + "    v_cROTGRAVA varchar2(6);"
cSQL += Chr(10) + "    v_cSimbolo varchar2(10);"
cSQL += Chr(10) + "    v_cmd varchar2(1000);"
cSQL += Chr(10) + "    v_cTabela varchar2(6);"
cSQL += Chr(10) + "    v_cMoeda varchar2(2);"
cSQL += Chr(10) + "    v_cE1_ITEMD varchar2(9); --Item contabil"
cSQL += Chr(10) + "    v_cE1_CLVLDB varchar2(9); --Classe de valor"
cSQL += Chr(10) + "    v_cSTATUSIMPORT varchar2(1);"
cSQL += Chr(10) + "    v_nE1_VLBOLP float;"
cSQL += Chr(10) + "    v_cE1_PORTADO varchar2(3);"
cSQL += Chr(10) + "    v_cE1_AGEDEP varchar2(5);"
cSQL += Chr(10) + "    v_cE1_CONTA varchar2(10);"
cSQL += Chr(10) + "    v_cE1_NUMBCO varchar2(20);"
cSQL += Chr(10) + "    v_cE1_SERVICO varchar2(10);"
cSQL += Chr(10) + "    v_nE1_IDBOLET float;"
cSQL += Chr(10) + "    v_nE1_NUMINSC float;"
cSQL += Chr(10) + "    v_nE1_PROCEL float;"
If ClsVersion("TIT_VALORFIES")
	cSQL += Chr(10) + "    v_nE1_VLFIES float;"
EndIf
cSQL += Chr(10) + "    v_cFILIALCTO varchar2(2);"
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "    v_cE1_TURMA varchar2(20);"
EndIf
cSQL += Chr(10) + "    v_nColigada int;"
If ClsVersion("TIT_IDPARCELA")
	cSQL += Chr(10) + "    v_nIDPARCELA int;"
EndIf
If ClsVersion("TIT_PRODUTO")
	cSQL += Chr(10) + "    v_cE1_PRODUTO varchar2(15);"
EndIf
If ClsVersion("TIT_PLNPAG")
	cSQL += Chr(10) + "    v_cE1_PLNPAG varchar2(10);"
EndIf
If ClsVersion("TIT_NENSINO")
	cSQL += Chr(10) + "    v_cE1_NIVENS float;"
EndIf
cSQL += Chr(10) + "    v_cGrupo varchar2(2);"
cSQL += Chr(10) + "    v_cPRFilial varchar2(12);"
cSQL += Chr(10)  
cSQL += Chr(10) + "    --Inicia procedure"
cSQL += Chr(10) + "    begin"
cSQL += Chr(10) + "      for i in 1 .. INT_TITULO_pkg.newRows.count loop "
cSQL += Chr(10) 
cSQL += Chr(10) + "        SELECT "
cSQL += Chr(10) + "        TIT_ROTGRAVA,"
cSQL += Chr(10) + "        TIT_STATUSIMPORT,"
cSQL += Chr(10) + "        TIT_PROCIMPORT,"
cSQL += Chr(10) + "        TIT_ID,"
cSQL += Chr(10) + "        TIT_STATUS,"
cSQL += Chr(10) + "        cast(TIT_COLIGADA as varchar2(1)),"
cSQL += Chr(10) + "        TIT_FILIAL,"
cSQL += Chr(10) + "        TIT_PREFIXO,"
cSQL += Chr(10) + "        TIT_IDTITULO,"
cSQL += Chr(10) + "        TIT_NRDOC,"
cSQL += Chr(10) + "        TIT_IDLAN,"
cSQL += Chr(10) + "        TIT_PARCELA,"
cSQL += Chr(10) + "        TIT_TIPO,"
cSQL += Chr(10) + "        TIT_NATUREZA,"
cSQL += Chr(10) + "        TIT_CLIENTE,"
cSQL += Chr(10) + "        '01',"
cSQL += Chr(10) + "        TIT_NOMECLI,"
cSQL += Chr(10) + "        TO_CHAR(TIT_EMISSAO,'YYYYMMDD'),"
cSQL += Chr(10) + "        TO_CHAR(TIT_VENCIMENTO,'YYYYMMDD'),"
cSQL += Chr(10) + "        TO_CHAR(TIT_VENCIMENTO,'YYYYMMDD'),"
cSQL += Chr(10) + "        TIT_VALOR,"
cSQL += Chr(10) + "        TIT_HISTORICO,"
cSQL += Chr(10) + "        TIT_CENTROCUSTO,"
cSQL += Chr(10) + "        '0', --0=Em Carteira"
cSQL += Chr(10) + "        TIT_DESCONTO,"
cSQL += Chr(10) + "        TIT_MULTA,"
cSQL += Chr(10) + "        TIT_MULTADIA,"
cSQL += Chr(10) + "        TIT_JUROS,"
cSQL += Chr(10) + "        TIT_VALORBAIXADO,"
cSQL += Chr(10) + "        TO_CHAR(TIT_VENCIMENTO,'YYYYMMDD'),"
cSQL += Chr(10) + "        TIT_JUROS,"
cSQL += Chr(10) + "        TIT_JUROSDIA,"
cSQL += Chr(10) + "        RTRIM(TIT_MOEDA),"
cSQL += Chr(10) + "        TIT_VALOR,"
cSQL += Chr(10) + "        TIT_STATUS,"
cSQL += Chr(10) + "        'S', --S=Indica que a gravacao eh originária do Classis"
cSQL += Chr(10) + "        TIT_NUMRA,"
cSQL += Chr(10) + "        TIT_VALORBOLSA,"
cSQL += Chr(10) + "        TIT_IDHABILITACAOFILIAL,"
cSQL += Chr(10) + "        TIT_MULTA,"
cSQL += Chr(10) + "        TIT_ITEMCONTABIL,"
cSQL += Chr(10) + "        TIT_CLASSEVALOR,"
cSQL += Chr(10) + "        TIT_VALORBOLSAPONT,"
cSQL += Chr(10) + "        TIT_BANCO,"
cSQL += Chr(10) + "        TIT_AGENCIA,"
cSQL += Chr(10) + "        TIT_CONTABCO,"
cSQL += Chr(10) + "        TIT_NOSSONUMERO,"
cSQL += Chr(10) + "        TIT_SERVICO,"
cSQL += Chr(10) + "        TIT_IDBOLETO,"
cSQL += Chr(10) + "        TIT_NUMEROINSC,"
cSQL += Chr(10) + "        TIT_PROCEL,"
If ClsVersion("TIT_VALORFIES")
	cSQL += Chr(10) + "        TIT_VALORFIES,"
EndIf
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "        TIT_TURMA,"
EndIf
cSQL += Chr(10) + "        TIT_COLIGADA"
If ClsVersion("TIT_IDPARCELA")
	cSQL += ","
	cSQL += Chr(10) + "        TIT_IDPARCELA"
EndIf
If ClsVersion("TIT_PRODUTO")
	cSQL += ","
	cSQL += Chr(10) + "        TIT_PRODUTO"
EndIf
If ClsVersion("TIT_PLNPAG")
	cSQL += ","
	cSQL += Chr(10) + "        TIT_PLNPAG"
EndIF
If ClsVersion("TIT_NENSINO")
	cSQL += ","
	cSQL += Chr(10) + "        TIT_NENSINO"
EndIf
cSQL += Chr(10) + "        INTO"
cSQL += Chr(10) + "        v_cROTGRAVA,"
cSQL += Chr(10) + "        v_cSTATUSIMPORT,"
cSQL += Chr(10) + "        v_cOperacao	   ,"
cSQL += Chr(10) + "        v_nID,"
cSQL += Chr(10) + "        v_cTIT_STATUS,"
cSQL += Chr(10) + "        v_cEmpresa,"
cSQL += Chr(10) + "        v_cE1_FILIAL,"
cSQL += Chr(10) + "        v_cE1_PREFIXO,"
cSQL += Chr(10) + "        v_cE1_NUM,"
cSQL += Chr(10) + "        v_cE1_NRDOC,"
cSQL += Chr(10) + "        v_nE1_IDLAN,"
cSQL += Chr(10) + "        v_cE1_PARCELA,"
cSQL += Chr(10) + "        v_cE1_TIPO,"
cSQL += Chr(10) + "        v_cE1_NATUREZ,"
cSQL += Chr(10) + "        v_cE1_CLIENTE,"
cSQL += Chr(10) + "        v_cE1_LOJA,"
cSQL += Chr(10) + "        v_cE1_NOMCLI,"
cSQL += Chr(10) + "        v_cE1_EMISSAO,"
cSQL += Chr(10) + "        v_cE1_VENCTO,"
cSQL += Chr(10) + "        v_cE1_VENCREA,"
cSQL += Chr(10) + "        v_nE1_VALOR,"
cSQL += Chr(10) + "        v_cE1_HIST,"
cSQL += Chr(10) + "        v_cE1_CCD,"
cSQL += Chr(10) + "        v_cE1_SITUACA,"
cSQL += Chr(10) + "        v_nE1_DESCONT,"
cSQL += Chr(10) + "        v_nE1_MULTA,"
cSQL += Chr(10) + "        v_nE1_MULTDIA,"
cSQL += Chr(10) + "        v_nE1_JUROS,"
cSQL += Chr(10) + "        v_nE1_VALLIQ,"
cSQL += Chr(10) + "        v_cE1_VENCORI,"
cSQL += Chr(10) + "        v_nE1_VALJUR,"
cSQL += Chr(10) + "        v_nE1_PORCJUR,"
cSQL += Chr(10) + "        v_cSimbolo,"
cSQL += Chr(10) + "        v_nE1_VLCRUZ,"
cSQL += Chr(10) + "        v_cE1_STATUS,"
cSQL += Chr(10) + "        v_cE1_ORIGEM,"
cSQL += Chr(10) + "        v_cE1_NUMRA,"
cSQL += Chr(10) + "        v_nE1_VLBOLSA,"
cSQL += Chr(10) + "        v_nE1_IDAPLIC,"
cSQL += Chr(10) + "        v_nE1_VLMULTA,"
cSQL += Chr(10) + "        v_cE1_ITEMD,"
cSQL += Chr(10) + "        v_cE1_CLVLDB,"
cSQL += Chr(10) + "        v_nE1_VLBOLP,"
cSQL += Chr(10) + "        v_cE1_PORTADO,"
cSQL += Chr(10) + "        v_cE1_AGEDEP,"
cSQL += Chr(10) + "        v_cE1_CONTA,"
cSQL += Chr(10) + "        v_cE1_NUMBCO,"
cSQL += Chr(10) + "        v_cE1_SERVICO,"
cSQL += Chr(10) + "        v_nE1_IDBOLET,"
cSQL += Chr(10) + "        v_nE1_NUMINSC,"
cSQL += Chr(10) + "        v_nE1_PROCEL,"
If ClsVersion("TIT_VALORFIES")
	cSQL += Chr(10) + "        v_nE1_VLFIES,"
EndIf
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "        v_cE1_TURMA,"
EndIf
cSQL += Chr(10) + "        v_nColigada"
If ClsVersion("TIT_IDPARCELA")
	cSQL += ","
	cSQL += Chr(10) + "        v_nIDPARCELA"
EndIf
If ClsVersion("TIT_PRODUTO")
	cSQL += ","
	cSQL += Chr(10) + "        v_cE1_PRODUTO"
EndIf
If ClsVersion("TIT_PLNPAG")
	cSQL += ","
	cSQL += Chr(10) + "        v_cE1_PLNPAG"
EndIf
If ClsVersion("TIT_NENSINO")
	cSQL += ","
	cSQL += Chr(10) + "        v_cE1_NIVENS"
EndIf
cSQL += Chr(10) + "        FROM INT_TITULO WHERE ROWID = INT_TITULO_pkg.newRows(i).rid;  "
cSQL += Chr(10)
cSQL += Chr(10) + "		  if (:new.TIT_GRUPO is null) then "
cSQL += Chr(10) + "				v_cGrupo := null; "
cSQL += Chr(10) + "				v_cPRFilial := null; "
cSQL += Chr(10) + "       else "
cSQL += Chr(10) + "				v_cGrupo := :new.TIT_GRUPO; "
cSQL += Chr(10) + "				v_cPRFilial := :new.TIT_PRFILIAL; "
cSQL += Chr(10) + "       end if; "
cSQL += Chr(10)
cSQL += Chr(10) + "        --Somente executa o processamento do restante da trigger, se a inclusao na tabela foi feita atraves do CLASSIS.NET (RM)"
cSQL += Chr(10) + "        if ((v_cROTGRAVA = 'S') and (v_cSTATUSIMPORT = '1')) then --Verifica se a inclusao na tabela INT_TITULO foi feita atraves do CLASSIS.NET (RM)"
cSQL += Chr(10)             
cSQL += Chr(10) + "            --Cancelamento do titulo atraves do Classis"
cSQL += Chr(10) + "            if (v_cOperacao = 'C') then "
cSQL += Chr(10) + "                v_cE1_BAIXA := v_cE1_BAIXA;"
cSQL += Chr(10) + "            else"
cSQL += Chr(10) + "                v_cE1_BAIXA := ' ';"
cSQL += Chr(10) + "            end if;"
cSQL += Chr(10) 
cSQL += Chr(10) + "            --Define os zeros a esquerda do codempresa"
cSQL += Chr(10) + "            if length(v_cEmpresa) = 1 then "
cSQL += Chr(10) + "                v_cEmpresa := '0'||v_cEmpresa;"
cSQL += Chr(10) + "            end if;"
cSQL += Chr(10)             
cSQL += Chr(10) + "            --Define o nome fisico da tabela SE1"
cSQL += Chr(10) + "            v_cTabela := 'SE1'||v_cEmpresa||'0';"
cSQL += Chr(10) + "            
cSQL += Chr(10) + "            --Ajusta o tamanho da variavel E1_BAIXA"
cSQL += Chr(10) + "            v_cE1_BAIXA := padr('E1_BAIXA', v_cE1_BAIXA, NULL, v_cTabela); "
cSQL += Chr(10)
cSQL += Chr(10) + "				if  (v_cGrupo IS NULL)  then"             
cSQL += Chr(10) + "         	   --Define o nome fisico da tabela CTO"
cSQL += Chr(10) + "            		v_cTabela := 'CTO'||v_cEmpresa||'0'; "
cSQL += Chr(10) 
cSQL += Chr(10) + "            		--Coleta o codigo da MOEDA"
cSQL += Chr(10) + "            		v_cmd := 'select CTO_MOEDA ';"
cSQL += Chr(10) + "            		v_cmd := v_cmd || ' from '||v_cTabela;"
cSQL += Chr(10) + "            		v_cmd := v_cmd || ' where CTO_FILIAL = '''||v_cE1_FILIAL||''' and  CTO_SIMB = '''||v_cSimbolo||''' and D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "            		EXECUTE IMMEDIATE v_cmd INTO v_cMoeda;"
cSQL += Chr(10) + "            		v_nE1_MOEDA := cast(v_cMoeda as float);"
cSQL += Chr(10) + "				Else"
cSQL += Chr(10) + "         	   --Define o nome fisico da tabela CTO"
cSQL += Chr(10) + "            		v_cTabela := 'CTO'||v_cGrupo||'0'; "
cSQL += Chr(10) 
cSQL += Chr(10) + "            		--Coleta o codigo da MOEDA"
cSQL += Chr(10) + "            		v_cmd := 'select CTO_MOEDA ';"
cSQL += Chr(10) + "            		v_cmd := v_cmd || ' from '||v_cTabela;"
cSQL += Chr(10) + "            		v_cmd := v_cmd || ' where CTO_FILIAL = '''||v_cE1_FILIAL||''' and  CTO_SIMB = '''||v_cSimbolo||''' and D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "            		EXECUTE IMMEDIATE v_cmd INTO v_cMoeda;"
cSQL += Chr(10) + "            		v_nE1_MOEDA := cast(v_cMoeda as float);"
cSQL += Chr(10) + "            end if;"
cSQL += Chr(10) 
cSQL += Chr(10) + "            --Verifica se o titulo estah baixado"
cSQL += Chr(10) + "            if v_cTIT_STATUS = 'B' then "
cSQL += Chr(10) + "                v_nE1_SALDO := 0; "
cSQL += Chr(10) + "            else "
cSQL += Chr(10) + "                v_nE1_SALDO := v_nE1_VALOR;"
cSQL += Chr(10) + "            end if;"
cSQL += Chr(10) 
cSQL += Chr(10) + "            --Executa Procedure para efetuar manutencao na tabela SE1"
cSQL += Chr(10) + "            pr_ContasReceber(	v_cOperacao, v_nID, v_cEmpresa, v_cE1_FILIAL, v_cE1_PREFIXO, v_cE1_NUM, "
cSQL += Chr(10) + "                        v_cE1_NRDOC, v_nE1_IDLAN, v_cE1_PARCELA, v_cE1_TIPO, v_cE1_NATUREZ, v_cE1_CLIENTE, "
cSQL += Chr(10) + "                        v_cE1_LOJA, v_cE1_NOMCLI, v_cE1_EMISSAO, v_cE1_VENCTO, v_cE1_VENCREA, v_nE1_VALOR, "
cSQL += Chr(10) + "                        v_cE1_BAIXA, v_cE1_HIST, v_cE1_CCD, v_cE1_SITUACA, v_nE1_SALDO, v_nE1_DESCONT, "
cSQL += Chr(10) + "                        v_nE1_MULTA, v_nE1_MULTDIA, v_nE1_JUROS, v_nE1_VALLIQ, v_cE1_VENCORI, v_nE1_VALJUR, "
cSQL += Chr(10) + "                        v_nE1_PORCJUR, v_nE1_MOEDA, v_nE1_VLCRUZ, v_cE1_STATUS, v_cE1_ORIGEM, v_cE1_NUMRA, "
cSQL += Chr(10) + "                        v_nE1_VLBOLSA, v_nE1_IDAPLIC, v_nE1_VLMULTA, v_cE1_ITEMD, v_cE1_CLVLDB, v_nE1_VLBOLP, "
cSQL += Chr(10) + "                        v_cE1_PORTADO, v_cE1_AGEDEP, v_cE1_CONTA, v_cE1_NUMBCO, v_cE1_SERVICO, v_nE1_IDBOLET, "
cSQL += Chr(10) + "                        v_nE1_NUMINSC, v_nE1_PROCEL "
If ClsVersion("TIT_VALORFIES")
	cSQL += Chr(10) + "                        ,v_nE1_VLFIES"
EndIf
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "                        ,v_cE1_TURMA"
EndIf
If ClsVersion("TIT_PRODUTO")
	cSQL += Chr(10) + "                        ,v_cE1_PRODUTO"
EndIf
If ClsVersion("TIT_PLNPAG")
	cSQL += Chr(10) + "                        ,v_cE1_PLNPAG"
EndIf
If ClsVersion("TIT_NENSINO")
	cSQL += Chr(10) + "                        ,v_cE1_NIVENS"
EndIf
cSQL += Chr(10) + "                        ,v_cGrupo,c_cPRFilial"
cSQL += Chr(10) + "                        );"
cSQL += Chr(10) 
If ClsVersion("TIT_TURMA") .and. ClsVersion("TIT_IDPARCELA")
	/*
	cSQL += Chr(10) + "            --Executa Procedure para atualizar campos de desconto condicional na SE1"
	cSQL += Chr(10) + "            pr_CalcDescontoCond( v_cEmpresa, v_nColigada, v_nID, v_cOperacao, v_cE1_FILIAL, v_cE1_PREFIXO,"
	cSQL += Chr(10) + "                                v_cE1_NUM, v_cE1_PARCELA, v_cE1_TIPO, v_nE1_IDLAN, v_cE1_NUMRA, v_cE1_TURMA, v_nIDPARCELA);"
	*/
EndIf
cSQL += Chr(10) 	 
cSQL += Chr(10) + "        end if;"
cSQL += Chr(10) + "    end loop; "
cSQL += Chr(10) + "end;"
cSQL += Chr(10) 
//Criptografa a trigger
cSql := PxCCripOra(cSql)
ClsSqlApply("TR_CONTASRECEBER",cSQL,TRIGGER)

return aRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCSPUnORA
Criação de Procedures do tipo "comparilhada" (nao carrega empresa). Para Banco de Dados ORACLE   

@author  Alberto Deviciente
@version P10
@since 	 17/07/08
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCSPUnORA()   
Local cSQL 		:= ""       
Local aRet 		:={}

cSQL := "create or replace procedure pr_INT_Aspas"
cSQL += Chr(10) + " ("
cSQL += Chr(10) + "	v_cString IN OUT varchar2 "
cSQL += Chr(10) + " )"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "is"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "/* __________________________________________________________________________________________"
cSQL += Chr(10) + "//| objeto:      | pr_INT_Aspas	- procedure										             |"
cSQL += Chr(10) + "//| data criação:| 04/12/2008                                								 |"
cSQL += Chr(10) + "//| hora criação:| 07:00																	 |"
cSQL += Chr(10) + "//| autor:		 | Alberto Deviciente    											         |"
cSQL += Chr(10) + "//| Uso:		 | microsiga protheus - integração								             |"
cSQL += Chr(10) + "//| objetivo:	 | Tratamento de String com apostrofo                               	     |"
cSQL += Chr(10) + "//|_________________________________________________________________________________________|"
cSQL += Chr(10) + "*/  "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "-- Declaracao de variaveis "
cSQL += Chr(10) + "v_cStringOri varchar2(500);"
cSQL += Chr(10) + "v_cAux varchar2(500);"
cSQL += Chr(10) + "v_nPos  int;"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + "	     v_cStringOri := rtrim(v_cString);"
cSQL += Chr(10) + "       v_cAux := '';"
cSQL += Chr(10) + "       v_nPos := 1;"
cSQL += Chr(10) + "	     "
cSQL += Chr(10) + "       while v_nPos > 0"
cSQL += Chr(10) + "	     loop"
cSQL += Chr(10) + "  		   v_nPos := instr(v_cStringOri,'''');"
cSQL += Chr(10) + "  		   if v_nPos > 0 then"
cSQL += Chr(10) + "  			    v_cAux := v_cAux||SubStr(v_cStringOri,1,v_nPos)||'''';"
cSQL += Chr(10) + "  			    v_cStringOri := SubStr(v_cStringOri,v_nPos+1,500);"
cSQL += Chr(10) + "         else"
cSQL += Chr(10) + "  			    v_cAux := v_cAux||SubStr(rtrim(v_cStringOri),1,500);"
cSQL += Chr(10) + "         end if;"
cSQL += Chr(10) + "       end loop;"
cSQL += Chr(10) + "       "
cSQL += Chr(10) + "       v_cString := v_cAux; --Retorno"
cSQL += Chr(10) + "       "
cSQL += Chr(10) + "       if v_cString is null then"
cSQL += Chr(10) + "            v_cString := ' ';"
cSQL += Chr(10) + "       end if;"
cSQL += Chr(10) + "       "
cSQL += Chr(10) + "end pr_INT_Aspas;"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografa a procedure³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := PxCCripOra(cSQL)
ClsSqlApply("pr_INT_Aspas",cSQL,PROC)

cSQL := "create or replace procedure pr_INT_XFILIAL"
cSQL += Chr(10) + "( "
cSQL += Chr(10) + "	p_cEmp varchar2,"
cSQL += Chr(10) + "	p_cAlias varchar2,"
cSQL += Chr(10) + "	p_cFil_Corrente varchar2,"
cSQL += Chr(10) + "	p_cFil_Ret in out varchar2"
cSQL += Chr(10) + "  ) "
cSQL += Chr(10) + "is"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "v_cmd varchar2(200);"
cSQL += Chr(10) + "v_nCount int ;"
cSQL += Chr(10) + "v_cEmpresa varchar(2);"
cSQL += Chr(10) + "V_nTamSub int;"
cSQL += Chr(10) + "V_nTotSub int;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + " "	
cSQL += Chr(10) + "  v_cEmpresa := rtrim(ltrim(p_cEmp)) ;		"
cSQL += Chr(10) + "	if (length(v_cEmpresa) = 1) then"
cSQL += Chr(10) + "     v_cEmpresa := '0' || v_cEmpresa ;"
cSQL += Chr(10) + "	end if;"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	if (length(v_cEmpresa) = 2) then"
cSQL += Chr(10) + "		v_cmd := 'SELECT (NVL(COUNT(*), 0))  FROM SX2'|| v_cEmpresa||'0 WHERE X2_CHAVE  = '''||p_cAlias||'''';"
cSQL += Chr(10) + "		EXECUTE IMMEDIATE  v_cmd into v_nCount ;"
cSQL += Chr(10) + "		"
cSQL += Chr(10) + "		if v_nCount > 0 then"
cSQL += Chr(10) + " 		"
cSQL += Chr(10) + "			p_cFil_Ret := p_cFil_Corrente ;"
cSQL += Chr(10) + "		else"
cSQL += Chr(10) + "    		p_cFil_Ret := '  ';"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + "	Else"
cSQL += Chr(10) + "		v_cmd := 'SELECT (NVL(COUNT(*), 0))  FROM SX2'|| v_cEmpresa||'0 WHERE X2_CHAVE  = '''||p_cAlias||''' and X2_MODOEMP = ''E''';"
cSQL += Chr(10) + "		EXECUTE IMMEDIATE  v_cmd into v_nCount ;"			
cSQL += Chr(10)
cSQL += Chr(10) + "		V_nTotSub = 0"
cSQL += Chr(10)
cSQL += Chr(10) + "		if v_nCount > 0 then"
cSQL += Chr(10)
cSQL += Chr(10) + "			v_cmd := 'SELECT X2_TAMUN FROM SX2'||v_cEmpresa||'0 where X2_CHAVES = '''||p_cAlias||'''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE  v_cmd into V_nTamSub ;"
cSQL += Chr(10)
cSQL += Chr(10) + "			V_nTotSub = V_nTamSub;"
cSQL += Chr(10)
cSQL += Chr(10) + "			v_cmd := 'SELECT (NVL(COUNT(*), 0))  FROM SX2'|| v_cEmpresa||'0 WHERE X2_CHAVE  = '''||p_cAlias||''' and X2_MODOUN = ''E''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE  v_cmd into v_nCount ;"			
cSQL += Chr(10)
cSQL += Chr(10) + "			if v_nCount > 0 then"
cSQL += Chr(10)
cSQL += Chr(10) + "				v_cmd := 'SELECT X2_TAMUN FROM SX2'||v_cEmpresa||'0 where X2_CHAVES = '''||p_cAlias||'''';"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE  v_cmd into V_nTamSub ;"
cSQL += Chr(10)
cSQL += Chr(10) + "				V_nTotSub = V_nTamSub + V_nTotSub;"
cSQL += Chr(10)
cSQL += Chr(10) + "				v_cmd := 'SELECT (NVL(COUNT(*), 0))  FROM SX2'|| v_cEmpresa||'0 WHERE X2_CHAVE  = '''||p_cAlias||''' and X2_MODO = ''E''';"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE  v_cmd into v_nCount ;"			
cSQL += Chr(10)
cSQL += Chr(10) + "				if v_nCount > 0 then"
cSQL += Chr(10)
cSQL += Chr(10) + "					v_cmd := 'SELECT X2_TAMUN FROM SX2'||v_cEmpresa||'0 where X2_CHAVES = '''||p_cAlias||'''';"
cSQL += Chr(10) + "					EXECUTE IMMEDIATE  v_cmd into V_nTamSub ;"
cSQL += Chr(10)
cSQL += Chr(10) + "					V_nTotSub = V_nTamSub + V_nTotSub;"
cSQL += Chr(10) + "				end if;"
cSQL += Chr(10) + "			end if;"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + "		p_cFil_Ret = SUBSTR(p_cFil_Corrente,1,V_nTamSub)
cSQL += Chr(10) + "	end if;"
cSQL += Chr(10) + "end pr_INT_XFILIAL;"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografa a procedure³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := PxCCripOra(cSql)
ClsSqlApply("pr_INT_XFILIAL",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure criada para tratamento de erro específico³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " create or replace procedure pr_gr_logtbl"
cSQL += Chr(10) + " ("
cSQL += Chr(10) + "   v_usuario	  varchar2,"
cSQL += Chr(10) + "   v_datainc	  varchar2,"
cSQL += Chr(10) + "   v_hora		  varchar2,"
cSQL += Chr(10) + "   v_error		  number,"
cSQL += Chr(10) + "   v_erroMsg	  varchar2,"
cSQL += Chr(10) + "   v_typeoper  varchar2,"
cSQL += Chr(10) + "   v_idrotina  varchar2 := 0,"
cSQL += Chr(10) + "   v_objname	  varchar2 := ' ',"
cSQL += Chr(10) + "   v_comandsql varchar2 := ' ',"
cSQL += Chr(10) + "   v_nretorno  out number"
cSQL += Chr(10) + " )"
cSQL += Chr(10) + " "
cSQL += Chr(10) + " is "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " /* ______________________________________________________________________________________________ "
cSQL += Chr(10) + " //| objeto:      | pr_gr_logtbl	- procedure						     							 | "
cSQL += Chr(10) + " //  data criação:| 10/07/2008"
cSQL += Chr(10) + " //  hora criação:| 07:00"
cSQL += Chr(10) + " //  autor:		 | Alberto Deviciente    "
cSQL += Chr(10) + " //  int:		 | microsiga protheus - integração "
cSQL += Chr(10) + " //  objetivo:	 | criação de tabela genérica de logs conforme transações de procedures	 "
cSQL += Chr(10) + " 				 | triggers e functions - sempre adicionar antes da cláusula rollback "
cSQL += Chr(10) + " //|______________________________________________________________________________________________| "
cSQL += Chr(10) + " */   "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " --Declaracao de variaveis"
cSQL += Chr(10) + " v_hostname	varchar2(60);"
cSQL += Chr(10) + " v_loginame	varchar2(50);"
cSQL += Chr(10) + " v_database_name varchar2(30);"
cSQL += Chr(10) + " v_cmd varchar2(2000);"
cSQL += Chr(10) + " v_qtd number;	"
cSQL += Chr(10) + ""
cSQL += Chr(10) + " begin  "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "     v_nretorno := 0; --0=Sucesso na transação "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "     --Verifica se a tabela 'LOG_TRANSACTION' existe na base "
cSQL += Chr(10) + "     v_cmd := 'select count(table_name) as qtd from ALL_TABLES where UPPER(table_name) = ''LOG_TRANSACTION'''; "
cSQL += Chr(10) + "     EXECUTE IMMEDIATE v_cmd INTO v_qtd;	 "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "   	if v_qtd = 0 then"
cSQL += Chr(10) + "        v_cmd := 'create table LOG_TRANSACTION ( '; "
cSQL += Chr(10) + "        v_cmd := v_cmd ||'  COL_ID		 NUMBER(18) NOT NULL, '; "
cSQL += Chr(10) + "        v_cmd := v_cmd ||'  COL_USER		 VARCHAR2(50) NOT NULL, '; "
cSQL += Chr(10) + "        v_cmd := v_cmd ||'  COL_DATA		 VARCHAR2(10) NOT NULL,	'; "
cSQL += Chr(10) + "        v_cmd := v_cmd ||'  COL_HORA		 VARCHAR2(8) NOT NULL, '; "
cSQL += Chr(10) + "        v_cmd := v_cmd ||'  COL_PROCESS	 VARCHAR2(800) NOT NULL, '; "
cSQL += Chr(10) + "        v_cmd := v_cmd ||'  COL_ROTINA    VARCHAR2(20) NOT NULL, ';	 "
cSQL += Chr(10) + "        v_cmd := v_cmd ||'  COL_PRODUTO   VARCHAR2(60) NOT NULL, ';	 "
cSQL += Chr(10) + "        v_cmd := v_cmd ||'  COL_HOSTNAME  VARCHAR2(60) NOT NULL, ';	 "
cSQL += Chr(10) + "        v_cmd := v_cmd ||'  COL_RAISERROR NUMBER NOT NULL, ';	 "
cSQL += Chr(10) + "        v_cmd := v_cmd ||'  COL_TYPEOPER  VARCHAR2(1), '; "
cSQL += Chr(10) + "        v_cmd := v_cmd ||'  COL_IDROTINAP NVARCHAR2(15), '; "
cSQL += Chr(10) + "        v_cmd := v_cmd ||'  COL_COMANDSQL VARCHAR2(4000) )'; "
cSQL += Chr(10) + "    "
cSQL += Chr(10) + "        EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + "   	end if; "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "     SELECT SYS_CONTEXT('USERENV','HOST') into v_hostname  FROM DUAL  ; "
cSQL += Chr(10) + "     SELECT SYS_CONTEXT('USERENV','CURRENT_USER') INTO v_loginame FROM DUAL ; "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "     --Verifica se a tabela 'LOG_TRANSACTION' foi criada na base	 "
cSQL += Chr(10) + "     v_cmd := 'select count(table_name) as qtd from ALL_TABLES where UPPER(table_name) = ''LOG_TRANSACTION'''; "
cSQL += Chr(10) + "     EXECUTE IMMEDIATE v_cmd INTO v_qtd;	 "
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "   	if v_qtd > 0 then"
cSQL += Chr(10) + "   		  insert into LOG_TRANSACTION "
cSQL += Chr(10) + "   			(COL_USER,COL_DATA,COL_HORA,COL_PROCESS,COL_ROTINA,COL_PRODUTO,COL_HOSTNAME,COL_RAISERROR,COL_MSGERROR,COL_TYPEOPER,COL_IDROTINAP,COL_COMANDSQL)" 
cSQL += Chr(10) + "   			values (v_loginame,v_datainc,v_hora,v_objname,'PROTHE','PROTHE',v_hostname,v_error,v_erroMsg,v_typeoper,v_idrotina,v_comandsql);	"
cSQL += Chr(10) + "         --COMMIT;	"
cSQL += Chr(10) + "   	else  "
cSQL += Chr(10) + "   			--Não existindo a tabela na base de dados o erro é apresentado 		 "
cSQL += Chr(10) + " 					v_database_name := ora_database_name; "
cSQL += Chr(10) + " 					--dbms_output.put_line('Tabela LOG_TRANSACTION não existente no database ' || v_database_name);	 "
cSQL += Chr(10) + "           raise_application_error(-20002, 'Tabela LOG_TRANSACTION não existente no database ' || v_database_name);  "
cSQL += Chr(10) + " 					v_nretorno := 1; --nos casos e não sucesso na transação	 "
cSQL += Chr(10) + "   	end if; "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " --Tratamento de erro"
cSQL += Chr(10) + " EXCEPTION "
cSQL += Chr(10) + " WHEN OTHERS THEN	"
cSQL += Chr(10) + " 	v_nretorno := 1; --nos casos e não sucesso na transação "
cSQL += Chr(10) + " 	--O erro é apresentado "
cSQL += Chr(10) + " 	--dbms_output.put_line('Erro ocorrido: ' || SQLERRM); "
cSQL += Chr(10) + " 	raise_application_error(-20002, 'Erro ocorrido: ' || SQLERRM); "
cSQL += Chr(10) + " end  pr_gr_logtbl;"     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografa a procedure³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := PxCCripOra(cSql)
ClsSqlApply("PR_GR_LOGTBL",cSQL,PROC)

cSQL := " create or replace procedure pr_ReturnOperation "
cSQL += Chr(10) + " ( "
cSQL += Chr(10) + "  v_tblOrigem  varchar2  := null,"
cSQL += Chr(10) + "  v_tblDestino varchar2  := null,"
cSQL += Chr(10) + "  p_cRegChave  varchar2  := null,"
cSQL += Chr(10) + "  v_cCampWhere varchar2  := null,"
cSQL += Chr(10) + "  v_cFiltWhere varchar2  := ' ',"
cSQL += Chr(10) + "  v_nSX5       int       := 0,"
cSQL += Chr(10) + "  v_cTabelaSX5 varchar2  := ' ',"
cSQL += Chr(10) + "	 v_cWhereQry  varchar2  := ' ',"
cSQL += Chr(10) + "	 v_cReplZero  varchar2  := '1',"
cSQL += Chr(10) + "  v_cOperacao  varchar2  := 'D',"
cSQL += Chr(10) + "	 v_cChaveSeek varchar2 	:= ' ',"
cSQL += Chr(10) + "	 v_cChaveAnt  varchar2  := ' ',"
cSQL += Chr(10) + "	 v_cDescrAnt  varchar2  := ' '"
cSQL += Chr(10) + " ) "
cSQL += Chr(10) + "is"
cSQL += Chr(10) + "/* ___________________________________________________________________________________________"
cSQL += Chr(10) + "//| objeto:      | pr_ReturnOperation  - procedure                      |"
cSQL += Chr(10) + "//  Data criação:| 31/07/2008  "
cSQL += Chr(10) + "//  hora criação:| 17:00"
cSQL += Chr(10) + "//  autor:       | denis dias de almeida  "
cSQL += Chr(10) + "//  int:         | microsiga protheus - integração"
cSQL += Chr(10) + "//  objetivo:    | validações referentes a registros encontrados no Protheus que não devem"
cSQL += Chr(10) + "                 | erros que os mesmos retornem "
cSQL += Chr(10) + "//               | I - Insert U - Update D - Delete      "
cSQL += Chr(10) + "//|___________________________________________________________________________________________|"
cSQL += Chr(10) + "*/"
cSQL += Chr(10) + " v_cmd        varchar2(4000);"
cSQL += Chr(10) + " v_cwhere     varchar2(4000);"
cSQL += Chr(10) + " v_contador   varchar2(4);"
cSQL += Chr(10) + " v_user       varchar2(10);"
cSQL += Chr(10) + " v_dtproc     varchar2(10);"
cSQL += Chr(10) + " v_hrproc     varchar2(8);"
cSQL += Chr(10) + " v_objname    varchar2(200);"
cSQL += Chr(10) + " v_return     varchar2(100);"
cSQL += Chr(10) + " v_message    varchar2(4000);"
cSQL += Chr(10) + " v_error      int;"
cSQL += Chr(10) + " v_cRegChave  varchar2(4000);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + " v_cwhere    := '';"
cSQL += Chr(10) + " v_contador  := 0;"
cSQL += Chr(10) + " v_cRegChave := p_cRegChave;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "  if( v_tblOrigem is not null and v_tblDestino is not null ) then "
cSQL += Chr(10) + "      if(v_cRegChave is not null and v_cCampWhere is not null) then"
cSQL += Chr(10) + "           if v_cWhereQry != ' ' then"
cSQL += Chr(10) + "              v_cwhere := v_cWhereQry;"
cSQL += Chr(10) + "           else"
cSQL += Chr(10) + "              v_cwhere := 'where '||v_cCampWhere||' in ('||v_cRegChave||')'||v_cFiltWhere;"
cSQL += Chr(10) + "           end if;"
cSQL += Chr(10) + "      end if; "
cSQL += Chr(10) + "      "
cSQL += Chr(10) + "      if( v_cwhere is null and v_tblDestino is not null ) then "
cSQL += Chr(10) + "          v_cmd := 'select count(*) from '||v_tblDestino||'" + PxCRetLink() +"';"
cSQL += Chr(10) + "          execute immediate v_cmd into v_contador;"
cSQL += Chr(10) + "          if v_contador > 0 then"
cSQL += Chr(10) + "              goto ReturnFailure;"
cSQL += Chr(10) + "          end if;"
cSQL += Chr(10) + "      else"
cSQL += Chr(10) + "          v_cmd := 'select count(*) from '||v_tblDestino||'"+ PxCRetLink() +"'||' '||v_cwhere;"
cSQL += Chr(10) + "          execute immediate v_cmd into v_contador;"
cSQL += Chr(10) + "          if v_contador > 0 then "
cSQL += Chr(10) + "             goto ReturnFailure;"
cSQL += Chr(10) + "          end if; "
cSQL += Chr(10) + "      end if; "
cSQL += Chr(10) + "      "
cSQL += Chr(10) + "  end if;"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "<<ReturnFailure>> "
cSQL += Chr(10) + "if v_contador > 0 then "
cSQL += Chr(10) + "    if v_nSX5 <> 0 then "
cSQL += Chr(10) + "    "
cSQL += Chr(10) + "				if v_cReplZero = '1' then --Replica com zeros a esquerda"
cSQL += Chr(10) + "				   v_cRegChave := lpad('0',length(v_cRegChave));"
cSQL += Chr(10) + "				end if;"
cSQL += Chr(10) + "        "
cSQL += Chr(10) + "        		v_cmd := ' ';"
cSQL += Chr(10) + "				--Se a opercao que estiver sendo executada no SX5 for 'D' (delecao), entao volta o registro pra nao deletado"
cSQL += Chr(10) + "				if v_cOperacao = 'D' then"
cSQL += Chr(10) + "						v_cmd := '(select max(R_E_C_N_O_) from '||v_tblOrigem||' where X5_CHAVE = '''||v_cRegChave||''' and X5_TABELA = '''||v_cTabelaSX5||''' and D_E_L_E_T_= ''*'')';"
cSQL += Chr(10) + "						v_cmd := 'update '||v_tblOrigem||' set D_E_L_E_T_ = '' '' where R_E_C_N_O_ = '||v_cmd||'';"
cSQL += Chr(10) + "				--Se a opercao que estiver sendo executada no SX5 for 'U' (alteracao), entao volta o registro com a chave e descricao anterior que estava"
cSQL += Chr(10) + "				elsif v_cOperacao = 'U' and v_cChaveSeek != ' ' and v_cChaveAnt != ' ' and v_cDescrAnt != ' ' then"
cSQL += Chr(10) + "						v_cmd := '(select max(R_E_C_N_O_) from '||v_tblOrigem||' where X5_CHAVE = '''||v_cChaveSeek||''' and X5_TABELA = '''||v_cTabelaSX5||''' and D_E_L_E_T_= '' '')';"
cSQL += Chr(10) + "						v_cmd := 'update '||v_tblOrigem||' set X5_CHAVE = '''||v_cChaveAnt||''', X5_DESCRI = '''||v_cDescrAnt||''' where R_E_C_N_O_ = '||v_cmd||'';"
cSQL += Chr(10) + "				end if;"
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "				execute immediate v_cmd;"
cSQL += Chr(10) + "        "
cSQL += Chr(10) + "    end if;"
cSQL += Chr(10) + "    v_user    := 'PROTHEUS'; "
cSQL += Chr(10) + "    v_dtproc  := to_char(sysdate, 'YYYYMMDD'); "
cSQL += Chr(10) + "    v_hrproc  := to_char(SYSDATE, 'HH24:MI:SS'); "
cSQL += Chr(10) + "    v_message := ' '; "
cSQL += Chr(10) + "		if v_cOperacao = 'U' then"
cSQL += Chr(10) + "        v_objname := 'Não será possível a alteração do registro pois existem relacionamentos entre as tabelas de Destino(['||v_tblDestino||'])';"
cSQL += Chr(10) + "		else"
cSQL += Chr(10) + "				v_objname := 'Não será possível a exclusão do registro pois existem relacionamentos entre as tabelas de Destino(['||v_tblDestino||'])';"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + "    --Gravação de Log independente "
cSQL += Chr(10) + "    pr_gr_logtbl(v_user,v_dtproc,v_hrproc,5111,v_message,'U',0,v_objname,v_cmd,v_return);"
cSQL += Chr(10) + "end if;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "exception "
cSQL += Chr(10) + "  when others then "
cSQL += Chr(10) + "    v_user			:= SYS_CONTEXT('USERENV','CURRENT_USER');"
cSQL += Chr(10) + "    v_dtproc		:= to_char(sysdate, 'YYYYMMDD');"
cSQL += Chr(10) + "    v_hrproc		:= to_char(SYSDATE, 'HH24:MI:SS');"
cSQL += Chr(10) + "    v_objname	:= 'Processamento efetuado pela rotina pr_ReturnOperation';"
cSQL += Chr(10) + "    v_message   := SQLERRM;"
cSQL += Chr(10) + "    v_error     := SQLCODE;"
cSQL += Chr(10) + "    --procedure para gravação de logs"
cSQL += Chr(10) + "    pr_gr_logtbl(v_user,v_dtproc,v_hrproc,v_error,v_message,'I',0,v_objname,v_cmd,v_return);"
cSQL += Chr(10) + "  raise;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + " End pr_ReturnOperation;"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografa a procedure³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := PxCCripOra(cSql)
ClsSqlApply("PR_RETURNOPERATION",cSQL,PROC)

cSQL := " create or replace procedure pr_TopConnVerif "
cSQL += Chr(10) + " (  "
cSQL += Chr(10) + "   v_nRecnoOld IN OUT varchar2, "
cSQL += Chr(10) + "   v_tab varchar2 "
cSQL += Chr(10) + "  ) "
cSQL += Chr(10) + "   "
cSQL += Chr(10) + " is "
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "/* __________________________________________________________________________________________"
cSQL += Chr(10) + "//| objeto:      | pr_TopConnVerif	- procedure												|"
cSQL += Chr(10) + "//  data criação:| 10/07/2008   																|"
cSQL += Chr(10) + "//  hora criação:| 07:00																		|"
cSQL += Chr(10) + "//  autor:		| Alberto Deviciente    													|"
cSQL += Chr(10) + "//  int:		 	| microsiga protheus - integração											|"
cSQL += Chr(10) + "//  objetivo:	| verifica se registro pode ou não ser incluído no campo recno				|"
cSQL += Chr(10) + "				 	| das tabelas do protheus													|"
cSQL += Chr(10) + "//|__________________________________________________________________________________________|"
cSQL += Chr(10) + "*/  "
cSQL += Chr(10) + "  "
cSQL += Chr(10) + " -- Declaracao de variaveis "
cSQL += Chr(10) + " v_cmd		   varchar2(1000); "
cSQL += Chr(10) + " v_rec		   varchar2(20); "
cSQL += Chr(10) + " v_recnoret varchar2(20); "
cSQL += Chr(10) + " v_rowcount number; "
cSQL += Chr(10) + "  "
cSQL += Chr(10) + " begin "
cSQL += Chr(10) + "  "
cSQL += Chr(10) + " 	v_rowcount := 0; "
cSQL += Chr(10) + "   "
cSQL += Chr(10) + "   v_cmd := 'select count(*) from '||v_tab||' where R_E_C_N_O_ = '||v_nRecnoOld; "
cSQL += Chr(10) + "   EXECUTE IMMEDIATE v_cmd INTO v_rowcount; "
cSQL += Chr(10) + "    "
cSQL += Chr(10) + "  	if v_rowcount > 0 then "
cSQL += Chr(10) + "       v_cmd := 'select max(R_E_C_N_O_)+1 MAXREC from '||v_tab; "
cSQL += Chr(10) + "       EXECUTE IMMEDIATE v_cmd INTO v_recnoret; "
cSQL += Chr(10) + "        "
cSQL += Chr(10) + "       if v_recnoret is NULL then "
cSQL += Chr(10) + "             v_recnoret := 1; "
cSQL += Chr(10) + "       end if; "
cSQL += Chr(10) + " 			 "
cSQL += Chr(10) + "       pr_TopConnVerif(v_recnoret, v_tab); "
cSQL += Chr(10) + " 			v_nRecnoOld := v_recnoret; "
cSQL += Chr(10) + " 	else "
cSQL += Chr(10) + " 			v_nRecnoOld := v_nRecnoOld; "
cSQL += Chr(10) + "   end if; "
cSQL += Chr(10) + "    "
cSQL += Chr(10) + " end pr_TopConnVerif; "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografa a procedure³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := PxCCripOra(cSql)
ClsSqlApply("PR_TOPCONNVERIF",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³pr_InsertLogTransaction  log de operações específicos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " create or replace procedure pr_InsertLogTransaction "
cSQL += Chr(10) + " ( "
cSQL += Chr(10) + " 	v_cmd		 varchar2, "
cSQL += Chr(10) + " 	v_user		 varchar2, "
cSQL += Chr(10) + " 	v_objname	 varchar2, "
cSQL += Chr(10) + " 	v_error		 number, "
cSQL += Chr(10) + " 	v_cId		 varchar2 := ' ', "
cSQL += Chr(10) + " 	v_ctype		 varchar2, "
cSQL += Chr(10) + " 	v_errMsg     varchar2, "
cSQL += Chr(10) + "   v_nindtran    number := 0 "
cSQL += Chr(10) + "  ) "
cSQL += Chr(10) + "  "
cSQL += Chr(10) + " is "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " /* ___________________________________________________________________________________________ "
cSQL += Chr(10) + " //| objeto:      | pr_InsertLogTransaction	- procedure					  | "
cSQL += Chr(10) + " //  Data criação:| 10/07/2008 "
cSQL += Chr(10) + " //  hora criação:| 07:00 "
cSQL += Chr(10) + " //  autor:		 | Alberto Deviciente     "
cSQL += Chr(10) + " //  int:		 | microsiga protheus - integração "
cSQL += Chr(10) + " //  objetivo:	 | efetua exclusao e insercao de comandos a serem executados independente de  "
cSQL += Chr(10) + " 				 | erros que os mesmos retornem  "
cSQL += Chr(10) + " //				 | I - Insert U - Update D - Delete "
cSQL += Chr(10) + " //|___________________________________________________________________________________________| "
cSQL += Chr(10) + " */ "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " --Declaracao de variaveis "
cSQL += Chr(10) + " v_cmd2   varchar2(4000); "
cSQL += Chr(10) + " v_dtproc varchar2(10) := to_char(sysdate, 'YYYYMMDD');  "
cSQL += Chr(10) + " v_hrproc varchar2(8)  := TO_CHAR(current_date,'HH24:MI:SS'); "
cSQL += Chr(10) + " v_return number; "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " begin "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " 	if v_ctype = 'I' then "
cSQL += Chr(10) + " 		pr_gr_logtbl(v_user,v_dtproc,v_hrproc,v_error,v_errMsg,'I',v_cId,v_objname,v_cmd,v_return); "
cSQL += Chr(10) + " 	elsif v_ctype = 'D' then "
cSQL += Chr(10) + " 		if v_nindtran is not null then "
cSQL += Chr(10) + " 			v_cmd2 := 'delete from LOG_TRANSACTION where COL_USER = '''||v_user||''' and COL_DATA = '''||v_dtproc||''' and COL_HORA = '''||v_hrproc||''''; "
cSQL += Chr(10) + "       		EXECUTE IMMEDIATE v_cmd2; "
cSQL += Chr(10) + "       		COMMIT; "
cSQL += Chr(10) + " 		end if; "
cSQL += Chr(10) + " 	else "
cSQL += Chr(10) + " 		if v_nindtran is not NULL then "
cSQL += Chr(10) + " 			v_cmd2 := 'update LOG_TRANSACTION set COL_RAISERROR='||''||cast(v_error as varchar2)||''||' where COL_USER = '''||v_user||''' and COL_DATA = '''||v_dtproc||''' and COL_HORA = '''||v_hrproc+'''';"
cSQL += Chr(10) + "       		EXECUTE IMMEDIATE v_cmd2; "
cSQL += Chr(10) + "       		COMMIT; "
cSQL += Chr(10) + " 		end if; "
cSQL += Chr(10) + " 	end if; "
cSQL += Chr(10) + "   "
cSQL += Chr(10) + " --Tratamento de erro "
cSQL += Chr(10) + " EXCEPTION "
cSQL += Chr(10) + " WHEN OTHERS THEN "
cSQL += Chr(10) + " 	--O erro é apresentado  "
cSQL += Chr(10) + " 	--dbms_output.put_line('Erro ocorrido: ' || SQLERRM); "
cSQL += Chr(10) + " 	raise_application_error(-20002, 'Erro ocorrido: ' || SQLERRM);  "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " end pr_InsertLogTransaction; "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografa a procedure³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := PxCCripOra(cSql)
ClsSqlApply("PR_INSERTLOGTRANSACTION",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_Cliente (Clientes)                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "create or replace procedure pr_Cliente"
cSQL += Chr(10) + "( "
cSQL += Chr(10) + "	p_cOperacao varchar2,"
cSQL += Chr(10) + "	p_nID int,"
cSQL += Chr(10) + "	p_cEmpresa varchar2,"
cSQL += Chr(10) + "	p_cA1_FILIAL varchar2,"
cSQL += Chr(10) + "	p_cA1_COD varchar2,"
cSQL += Chr(10) + "	p_cA1_LOJA varchar2,"
cSQL += Chr(10) + "	p_cA1_NOME varchar2,"
cSQL += Chr(10) + "	p_cA1_PESSOA varchar2,"
cSQL += Chr(10) + "	p_cA1_NREDUZ varchar2,"
cSQL += Chr(10) + "	p_cA1_END varchar2,"
cSQL += Chr(10) + "	p_cA1_TIPO varchar2,"
cSQL += Chr(10) + "	p_cA1_MUN varchar2,"
If cPaisLoc == "MEX"
	cSQL += Chr(10) + "	p_cA1_EST varchar2,"
	cSQL += Chr(10) + "	p_cA1_ESTC varchar2,"
	cSQL += Chr(10) + "	p_cA1_ESTE varchar2,"
Else // "BRA", "PTG", "COL"
	//Trecho Brasil esta igual ao Mexico pois nao foi declarado o tamanho. Manter assim para facilitar futuras manutencoes - SIGA3286
	cSQL += Chr(10) + "	p_cA1_EST varchar2,"
	cSQL += Chr(10) + "	p_cA1_ESTC varchar2,"
	cSQL += Chr(10) + "	p_cA1_ESTE varchar2,"
EndIf
cSQL += Chr(10) + "	p_cA1_BAIRRO varchar2,"
cSQL += Chr(10) + "	p_cA1_ESTADO varchar2,"
cSQL += Chr(10) + "	p_cA1_CEP varchar2,"
cSQL += Chr(10) + "	p_cA1_TEL varchar2,"
cSQL += Chr(10) + "	p_cA1_TELEX varchar2,"
cSQL += Chr(10) + "	p_cA1_FAX varchar2,"
cSQL += Chr(10) + "	p_cA1_ENDCOB varchar2,"
cSQL += Chr(10) + "	p_cA1_PAIS varchar2,"
cSQL += Chr(10) + "	p_cA1_ENDENT varchar2,"
cSQL += Chr(10) + "	p_cA1_CONTATO varchar2,"
cSQL += Chr(10) + "	p_cA1_CGC varchar2,"
cSQL += Chr(10) + "	p_cA1_INSCR varchar2,"
cSQL += Chr(10) + "	p_cA1_INSCRM varchar2,"
cSQL += Chr(10) + "	p_cA1_RG varchar2,"
cSQL += Chr(10) + "	p_cA1_DTNASC varchar2,"
cSQL += Chr(10) + "	p_cA1_BAIRROC varchar2,"
cSQL += Chr(10) + "	p_cA1_CEPC varchar2,"
cSQL += Chr(10) + "	p_cA1_MUNC varchar2,"
cSQL += Chr(10) + "	p_cA1_BAIRROE varchar2,"
cSQL += Chr(10) + "	p_cA1_CEPE varchar2,"
cSQL += Chr(10) + "	p_cA1_MUNE varchar2,"
cSQL += Chr(10) + "	p_cA1_EMAIL varchar2,"
cSQL += Chr(10) + "	p_cA1_MSBLQL varchar2,"
cSQL += Chr(10) + "	p_cA1_ORIGEM varchar2"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES") 
	cSQL += ","
	cSQL += Chr(10) + "	p_cA1_NOMEPES varchar2"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += ","
	cSQL += Chr(10) + "	p_cA1_NOMEMAT varchar2"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += ","
	cSQL += Chr(10) + "	p_cA1_NOMEPAT varchar2"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += ","
	cSQL += Chr(10) + "	p_cA1_CURP varchar2"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += ","
	cSQL += Chr(10) + "	p_cA1_NROINT varchar2"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += ","
	cSQL += Chr(10) + "	p_cA1_COD_MUN varchar2"
EndIf
cSQL += ","
cSQL += Chr(10) + "	p_cGrupo varchar2,"
cSQL += Chr(10) + "	p_cPRfilial varchar2"
cSQL += Chr(10) + ") "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "is "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 09/07/2008"
cSQL += Chr(10) + "-- Description:	Procedure - Efetua a manutencao (inclusao, alteracao e exclusao) "
cSQL += Chr(10) + "--              na tabela SA1 (Clientes) do Protheus"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + " "
cSQL += Chr(10) + "v_cA1_FILIAL varchar2(2);"
cSQL += Chr(10) + "v_cA1_COD varchar2("+ ClsTamX3("A1_COD") +");"
cSQL += Chr(10) + "v_cA1_LOJA varchar2(2);"
cSQL += Chr(10) + "v_cA1_NOME varchar2(40);"
cSQL += Chr(10) + "v_cA1_PESSOA varchar2(1);"
cSQL += Chr(10) + "v_cA1_NREDUZ varchar2(20);"
cSQL += Chr(10) + "v_cA1_END varchar2(140);"
cSQL += Chr(10) + "v_cA1_TIPO varchar2(1);"
cSQL += Chr(10) + "v_cA1_MUN varchar2("+ ClsTamX3("A1_MUN") + ");"
If cPaisLoc == "MEX"
	cSQL += Chr(10) + "v_cA1_EST varchar2(5);"
	cSQL += Chr(10) + "v_cA1_ESTC varchar2(5);"	
	cSQL += Chr(10) + "v_cA1_ESTE varchar2(5);"
Else // "BRA", "PTG", "COL"
	cSQL += Chr(10) + "v_cA1_EST varchar2(2);"
	cSQL += Chr(10) + "v_cA1_ESTC varchar2(2);"	
	cSQL += Chr(10) + "v_cA1_ESTE varchar2(2);"
EndIf
cSQL += Chr(10) + "v_cA1_BAIRRO varchar2(30);"
cSQL += Chr(10) + "v_cA1_ESTADO varchar2(20);"
cSQL += Chr(10) + "v_cA1_CEP varchar2(9);"
cSQL += Chr(10) + "v_cA1_TEL varchar2(15);"
cSQL += Chr(10) + "v_cA1_TELEX varchar2(10);"
cSQL += Chr(10) + "v_cA1_FAX varchar2(15);"
cSQL += Chr(10) + "v_cA1_ENDCOB varchar2(140);"
cSQL += Chr(10) + "v_cA1_PAIS varchar2(3);"
cSQL += Chr(10) + "v_cA1_ENDENT varchar2(140);"
cSQL += Chr(10) + "v_cA1_CONTATO varchar2(15);"
cSQL += Chr(10) + "v_cA1_CGC varchar2(14);"
cSQL += Chr(10) + "v_cA1_INSCR varchar2(18);"
cSQL += Chr(10) + "v_cA1_INSCRM varchar2(18);"
cSQL += Chr(10) + "v_cA1_RG varchar2(15);"
cSQL += Chr(10) + "v_cA1_DTNASC varchar2(8);"
cSQL += Chr(10) + "v_cA1_BAIRROC varchar2(30);"
cSQL += Chr(10) + "v_cA1_CEPC varchar2(9);"
cSQL += Chr(10) + "v_cA1_MUNC varchar2(15);"
cSQL += Chr(10) + "v_cA1_BAIRROE varchar2(30);"
cSQL += Chr(10) + "v_cA1_CEPE varchar2(9);"
cSQL += Chr(10) + "v_cA1_MUNE varchar2(15);"
cSQL += Chr(10) + "v_cA1_EMAIL varchar2(30);"
cSQL += Chr(10) + "v_cA1_MSBLQL varchar2(1);"
cSQL += Chr(10) + "v_cA1_ORIGEM varchar2(2);"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES") 
	cSQL += Chr(10) + "v_cA1_NOMEPES varchar2(20);"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "v_cA1_NOMEMAT varchar2(20);"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "v_cA1_NOMEPAT varchar2(20);"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += Chr(10) + "v_cA1_CURP varchar2(18);"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "v_cA1_NROINT varchar2(15);"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "v_cA1_COD_MUN varchar2(5);"
EndIf
cSQL += Chr(10) + " "
cSQL += Chr(10) + "v_nRecno    nvarchar2(20);"
cSQL += Chr(10) + "v_cTabela   varchar2(6);"
cSQL += Chr(10) + "v_cmd	      varchar2(3826) := ' ';"
cSQL += Chr(10) + "v_qtd       number;"
cSQL += Chr(10) + ""
cSQL += Chr(10) + "--Variáveis para tratamento de log"
cSQL += Chr(10) + "v_user      varchar2(55)  := 'RM';"
cSQL += Chr(10) + "v_objname   varchar2(100) := 'Processamento efetuado pela rotina pr_Cliente';"
cSQL += Chr(10) + "v_error     number := 0;"
cSQL += Chr(10) + "v_erro_msg  varchar2(2000) := ' ';"
cSQL += Chr(10) + "v_cChave    nvarchar2(15);"
cSQL += Chr(10) + "v_cGrupo varchar2(2);"
cSQL += Chr(10) + "v_cPRFilial varchar2(12);"
cSQL += Chr(10) + "v_cEmpresa varchar2(2);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	--tratamento de log"
cSQL += Chr(10) + "	v_cChave := ltrim(rtrim(cast(p_nID as varchar2)));"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	if  (p_cGrupo IS NOT NULL)  then"
cSQL += Chr(10) + "		v_cEmpresa = p_cGrupo;" 
cSQL += Chr(10) + "		v_cA1_FILIAL = p_cPRfilial;"
cSQL += Chr(10) + "	Else
cSQL += Chr(10) + "		v_cEmpresa = p_cEmpresa;" 
cSQL += Chr(10) + "	End If;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	/* Compoe o nome da tabela */"
cSQL += Chr(10) + "	v_cTabela := rtrim(ltrim(v_cEmpresa));"
cSQL += Chr(10) + "	if length(v_cTabela) = 1 then"
cSQL += Chr(10) + "			v_cTabela := '0' || v_cTabela;"
cSQL += Chr(10) + "	end if;"
cSQL += Chr(10) + "	v_cTabela := 'SA1'||v_cTabela||'0';"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	/* Verifica se a tabela existe */"
cSQL += Chr(10) + "v_cmd := 'select count(table_name) as qtd from ALL_TABLES where table_name = '''||v_cTabela||'''';"
cSQL += Chr(10) + "EXECUTE IMMEDIATE v_cmd INTO v_qtd;"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "	if v_qtd > 0 then"
cSQL += Chr(10) + "		--Busca a filial correta (compartilhada ou exclusiva) "
cSQL += Chr(10) + "		pr_INT_XFILIAL(v_cEmpresa, 'SA1', p_cA1_FILIAL, v_cA1_FILIAL); "
cSQL += Chr(10) + "		"
cSQL += Chr(10) + "		v_cA1_NOME := p_cA1_NOME;"
cSQL += Chr(10) + "		v_cA1_NREDUZ := p_cA1_NREDUZ;"
cSQL += Chr(10) + "		v_cA1_END := p_cA1_END;"
cSQL += Chr(10) + "		v_cA1_MUN := p_cA1_MUN;"
cSQL += Chr(10) + "		v_cA1_BAIRRO := p_cA1_BAIRRO;"
cSQL += Chr(10) + "		v_cA1_ENDCOB := p_cA1_ENDCOB;"
cSQL += Chr(10) + "		v_cA1_BAIRROC := p_cA1_BAIRROC;"
cSQL += Chr(10) + "		v_cA1_MUNC := p_cA1_MUNC;"
cSQL += Chr(10) + "		v_cA1_ENDENT := p_cA1_ENDENT;"
cSQL += Chr(10) + "		v_cA1_BAIRROE := p_cA1_BAIRROE;"
cSQL += Chr(10) + "		v_cA1_MUNE := p_cA1_MUNE;"
cSQL += Chr(10) + "		v_cA1_CONTATO := p_cA1_CONTATO;"
cSQL += Chr(10) + "		"
cSQL += Chr(10) + "		if (p_cOperacao = 'I') or (p_cOperacao = 'U') then --Inclusao ou Alteracao"
cSQL += Chr(10) + "			-- Preenche com espacos em branco no final da variavel de acordo com o tamanho do campo"
cSQL += Chr(10) + "			v_cA1_FILIAL := padr('A1_FILIAL', v_cA1_FILIAL , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_COD := padr('A1_COD', p_cA1_COD , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_LOJA := padr('A1_LOJA', p_cA1_LOJA , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_PESSOA := padr('A1_PESSOA', p_cA1_PESSOA , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_TIPO := padr('A1_TIPO', p_cA1_TIPO , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_EST := padr('A1_EST', p_cA1_EST , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_ESTADO := padr('A1_ESTADO', p_cA1_ESTADO , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_CEP := padr('A1_CEP', p_cA1_CEP , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_TEL := padr('A1_TEL', p_cA1_TEL , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_TELEX := padr('A1_TELEX', p_cA1_TELEX , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_FAX := padr('A1_FAX', p_cA1_FAX , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_PAIS := padr('A1_PAIS', p_cA1_PAIS , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_CGC := padr('A1_CGC', p_cA1_CGC , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_INSCR := padr('A1_INSCR', p_cA1_INSCR , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_INSCRM := padr('A1_INSCRM', p_cA1_INSCRM , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_RG := padr('A1_RG', p_cA1_RG , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_DTNASC := padr('A1_DTNASC', p_cA1_DTNASC , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_CEPC := padr('A1_CEPC', p_cA1_CEPC , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_ESTC := padr('A1_ESTC', p_cA1_ESTC , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_CEPE := padr('A1_CEPE', p_cA1_CEPE , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_ESTE := padr('A1_ESTE', p_cA1_ESTE , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_EMAIL := padr('A1_EMAIL', p_cA1_EMAIL , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_MSBLQL := padr('A1_MSBLQL', p_cA1_MSBLQL , NULL,v_cTabela); "
cSQL += Chr(10) + "			v_cA1_ORIGEM := padr('A1_ORIGEM', p_cA1_ORIGEM , NULL,v_cTabela); "
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES") 
	cSQL += Chr(10) + "			v_cA1_NOMEPES := padr('A1_NOMEPES', p_cA1_NOMEPES , NULL,v_cTabela); "
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "			v_cA1_NOMEMAT := padr('A1_NOMEMAT', p_cA1_NOMEMAT , NULL,v_cTabela); "
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "			v_cA1_NOMEPAT := padr('A1_NOMEPAT', p_cA1_NOMEPAT , NULL,v_cTabela); "
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += Chr(10) + "			v_cA1_CURP := padr('A1_CURP', p_cA1_CURP , NULL,v_cTabela); "
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "			v_cA1_NROINT := padr('A1_NROINT', p_cA1_NROINT , NULL,v_cTabela); "
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "			v_cA1_COD_MUN := padr('A1_COD_MUN', p_cA1_COD_MUN , NULL,v_cTabela); "
EndIf
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_NOME e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_NOME);"
cSQL += Chr(10) + "			v_cA1_NOME := padr('A1_NOME', v_cA1_NOME , NULL,v_cTabela); "
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_NREDUZ e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_NREDUZ);"
cSQL += Chr(10) + "			v_cA1_NREDUZ := padr('A1_NREDUZ', v_cA1_NREDUZ , NULL,v_cTabela); "
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_END e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_END);"
cSQL += Chr(10) + "			v_cA1_END := padr('A1_END', v_cA1_END , NULL,v_cTabela); "
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_MUN e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_MUN);"
cSQL += Chr(10) + "			v_cA1_MUN := padr('A1_MUN', v_cA1_MUN , NULL,v_cTabela); "
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_BAIRRO e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_BAIRRO);"
cSQL += Chr(10) + "			v_cA1_BAIRRO := padr('A1_BAIRRO', v_cA1_BAIRRO , NULL,v_cTabela); "
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_ENDCOB e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_ENDCOB);"
cSQL += Chr(10) + "			v_cA1_ENDCOB := padr('A1_ENDCOB', v_cA1_ENDCOB , NULL,v_cTabela); "
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_BAIRROC e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_BAIRROC);"
cSQL += Chr(10) + "			v_cA1_BAIRROC := padr('A1_BAIRROC', v_cA1_BAIRROC , NULL,v_cTabela); "
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_MUNC e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_MUNC);"
cSQL += Chr(10) + "			v_cA1_MUNC := padr('A1_MUNC', v_cA1_MUNC , NULL,v_cTabela); "
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_ENDENT e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_ENDENT);"
cSQL += Chr(10) + "			v_cA1_ENDENT := padr('A1_ENDENT', v_cA1_ENDENT , NULL,v_cTabela); "
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_BAIRROE e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_BAIRROE);"
cSQL += Chr(10) + "			v_cA1_BAIRROE := padr('A1_BAIRROE', v_cA1_BAIRROE , NULL,v_cTabela); "
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_MUNE e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_MUNE);"
cSQL += Chr(10) + "			v_cA1_MUNE := padr('A1_MUNE', v_cA1_MUNE , NULL,v_cTabela); "
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_CONTATO e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_CONTATO);"
cSQL += Chr(10) + "			v_cA1_CONTATO := padr('A1_CONTATO', v_cA1_CONTATO , NULL,v_cTabela); "
cSQL += Chr(10) + "          "
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES")
	cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_NOMEPES e faz o tratamento necessario para nao dar erro"
	cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_NOMEPES);"
	cSQL += Chr(10) + "			v_cA1_NOMEPES := padr('A1_NOMEPES', v_cA1_NOMEPES , NULL,v_cTabela); "
	cSQL += Chr(10) + "          "
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_NOMEMAT e faz o tratamento necessario para nao dar erro"
	cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_NOMEMAT);"
	cSQL += Chr(10) + "			v_cA1_NOMEMAT := padr('A1_NOMEMAT', v_cA1_NOMEMAT , NULL,v_cTabela); "
	cSQL += Chr(10) + "          "
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_NOMEPAT e faz o tratamento necessario para nao dar erro"
	cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_NOMEPAT);"
	cSQL += Chr(10) + "			v_cA1_NOMEPAT := padr('A1_NOMEPAT', v_cA1_NOMEPAT , NULL,v_cTabela); "
	cSQL += Chr(10) + "          "
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_CURP e faz o tratamento necessario para nao dar erro"
	cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_CURP);"
	cSQL += Chr(10) + "			v_cA1_CURP := padr('A1_CURP', v_cA1_CURP , NULL,v_cTabela); "
	cSQL += Chr(10) + "          "
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo A1_NROINT e faz o tratamento necessario para nao dar erro"
	cSQL += Chr(10) + "			pr_INT_Aspas(v_cA1_NROINT);"
	cSQL += Chr(10) + "			v_cA1_NROINT := padr('A1_NROINT', v_cA1_NROINT , NULL,v_cTabela); "
	cSQL += Chr(10) + "          "
EndIf
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "		else"
cSQL += Chr(10) + "			-- Preenche com espacos em branco no final da variavel de acordo com o tamanho do campo"
cSQL += Chr(10) + "			v_cA1_FILIAL := padr('A1_FILIAL', v_cA1_FILIAL , NULL, v_cTabela);"
cSQL += Chr(10) + "			v_cA1_COD := padr('A1_COD', p_cA1_COD , NULL,v_cTabela);"
cSQL += Chr(10) + "			v_cA1_LOJA := padr('A1_LOJA', p_cA1_LOJA , NULL,v_cTabela);"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + "      	"
cSQL += Chr(10) + "		if (p_cOperacao = 'I') then --Inclusao"
cSQL += Chr(10) + "			/* Antes de inserir verifica se ainda nao existe o registro */"
cSQL += Chr(10) + "			v_cmd := 'select count(A1_COD) as qtd from '||v_cTabela||' where ((A1_FILIAL = '''||v_cA1_FILIAL||''' && A1_COD = '''||v_cA1_COD||''' && A1_LOJA = '''||v_cA1_LOJA||''') || (A1_FILIAL = '''||v_cA1_FILIAL||''' && A1_CGC = '''||v_cA1_CGC||''' && A1_CGC <> '' '')) and D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd INTO v_qtd;"
cSQL += Chr(10) + "				"
cSQL += Chr(10) + "			if v_qtd = 0 then --Verifica se ainda nao existe o registro na tabela SA1"
cSQL += Chr(10) + "				/* Busca o proximo recno disponivel */"
cSQL += Chr(10) + "				v_cmd := 'select nvl(max(R_E_C_N_O_)+1,1) as MAXREC from '||v_cTabela;"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd INTO v_nRecno;"
cSQL += Chr(10) + "							"
cSQL += Chr(10) + "				/* Verifica se o recno esta disponivel */"
cSQL += Chr(10) + "				pr_TopConnVerif(v_nRecno, v_cTabela);"
cSQL += Chr(10) + "              "
cSQL += Chr(10) + "				/* Efetua a Inclusao */"
cSQL += Chr(10) + "				v_cmd := 'insert into ' || v_cTabela;"
cSQL += Chr(10) + "				v_cmd := v_cmd || ' (A1_FILIAL,A1_COD,A1_LOJA,A1_NOME,A1_PESSOA,A1_NREDUZ,A1_END,A1_TIPO,A1_MUN,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'A1_EST,A1_BAIRRO,A1_ESTADO,A1_CEP,A1_TEL,A1_TELEX,A1_FAX,A1_ENDCOB,A1_PAIS,A1_ENDENT,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'A1_CONTATO,A1_CGC,A1_INSCR,A1_INSCRM,A1_RG,A1_DTNASC,A1_BAIRROC,A1_CEPC,A1_MUNC,A1_ESTC,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'A1_BAIRROE,A1_CEPE,A1_MUNE,A1_ESTE,A1_EMAIL,A1_MSBLQL,A1_ORIGEM,';"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES") 
	cSQL += Chr(10) + "				v_cmd := v_cmd || 'A1_NOMEPES,';"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "				v_cmd := v_cmd || 'A1_NOMEMAT,';"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "				v_cmd := v_cmd || 'A1_NOMEPAT,';"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += Chr(10) + "				v_cmd := v_cmd || 'A1_CURP,';"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "				v_cmd := v_cmd || 'A1_NROINT,';"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "				v_cmd := v_cmd || 'A1_COD_MUN,';"
EndIf
cSQL += Chr(10) + "				v_cmd := v_cmd || 'R_E_C_N_O_)';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ' values ('''||v_cA1_FILIAL||''','''||v_cA1_COD||''','''||v_cA1_LOJA||''','''||v_cA1_NOME||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cA1_PESSOA||''','''||v_cA1_NREDUZ||''','''||v_cA1_END||''','''||v_cA1_TIPO||''','''||v_cA1_MUN||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cA1_EST||''','''||v_cA1_BAIRRO||''','''||v_cA1_ESTADO||''','''||v_cA1_CEP||''','''||v_cA1_TEL||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cA1_TELEX||''','''||v_cA1_FAX||''','''||v_cA1_ENDCOB||''','''||v_cA1_PAIS||''','''||v_cA1_ENDENT||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cA1_CONTATO||''','''||v_cA1_CGC||''','''||v_cA1_INSCR||''','''||v_cA1_INSCRM||''','''||v_cA1_RG||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cA1_DTNASC||''','''||v_cA1_BAIRROC||''','''||v_cA1_CEPC||''','''||v_cA1_MUNC||''','''||v_cA1_ESTC||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cA1_BAIRROE||''','''||v_cA1_CEPE||''','''||v_cA1_MUNE||''','''||v_cA1_ESTE||''','''||v_cA1_EMAIL||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cA1_MSBLQL||''','''||v_cA1_ORIGEM||''',';"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES") 
	cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cA1_NOMEPES||''',';"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cA1_NOMEMAT||''',';"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cA1_NOMEPAT||''',';"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cA1_CURP||''',';"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cA1_NROINT||''',';"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cA1_COD_MUN||''',';"
EndIf
cSQL += Chr(10) + "				v_cmd := v_cmd || v_nRecno ||')';"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + "              "
cSQL += Chr(10) + "				-- Atualiza o registro da tabela INT_CLIENTE, para STATUS 2=Processado"
cSQL += Chr(10) + "				update INT_CLIENTE set CLI_STATUSIMPORT = '2'	where CLI_ID = p_nID;"
cSQL += Chr(10) + "			else"
cSQL += Chr(10) + "				-- Atualiza o registro da tabela INT_CLIENTE, informando a inconsistência existente"
cSQL += Chr(10) + "				update INT_CLIENTE set CLI_STATUSIMPORT = '3', CLI_OBSIMPORT = 'Registro ja existente na tabela '||v_cTabela||'. Não é permitido incluir registro duplicado.'"
cSQL += Chr(10) + "				where CLI_ID = p_nID;"
cSQL += Chr(10) + "			end if;"
cSQL += Chr(10) + "		elsif (p_cOperacao = 'U') then --Alteracao"
cSQL += Chr(10) + "			/* Efetua a Alteracao */"
cSQL += Chr(10) + "			v_cmd := 'update ' || v_cTabela || ' set';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' A1_FILIAL = '''||v_cA1_FILIAL||''',A1_COD = '''||v_cA1_COD||''',A1_LOJA = '''||v_cA1_LOJA||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_NOME = '''||v_cA1_NOME||''',A1_PESSOA = '''||v_cA1_PESSOA||''',A1_NREDUZ = '''||v_cA1_NREDUZ||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_END = '''||v_cA1_END||''',A1_TIPO = '''||v_cA1_TIPO||''',A1_MUN = '''||v_cA1_MUN||''',A1_EST = '''||v_cA1_EST||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_BAIRRO = '''||v_cA1_BAIRRO||''',A1_ESTADO = '''||v_cA1_ESTADO||''',A1_CEP = '''||v_cA1_CEP||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_TEL = '''||v_cA1_TEL||''',A1_TELEX = '''||v_cA1_TELEX||''',A1_FAX = '''||v_cA1_FAX||''',A1_ENDCOB = '''||v_cA1_ENDCOB||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_PAIS = '''||v_cA1_PAIS||''',A1_ENDENT = '''||v_cA1_ENDENT||''',A1_CONTATO = '''||v_cA1_CONTATO||''',A1_CGC = '''||v_cA1_CGC||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_INSCR = '''||v_cA1_INSCR||''',A1_INSCRM = '''||v_cA1_INSCRM||''',A1_RG = '''||v_cA1_RG||''',A1_DTNASC = '''||v_cA1_DTNASC||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_BAIRROC = '''||v_cA1_BAIRROC||''',A1_CEPC = '''||v_cA1_CEPC||''',A1_MUNC = '''||v_cA1_MUNC||''',A1_ESTC = '''||v_cA1_ESTC||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_BAIRROE = '''||v_cA1_BAIRROE||''',A1_CEPE = '''||v_cA1_CEPE||''',A1_MUNE = '''||v_cA1_MUNE||''',A1_ESTE = '''||v_cA1_ESTE||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_EMAIL = '''||v_cA1_EMAIL||''',A1_MSBLQL = '''||v_cA1_MSBLQL||''',A1_ORIGEM = '''||v_cA1_ORIGEM||'''';"
If ClsVersion("CLI_PRIMEIRONOME") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPES") 
	cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_NOMEPES = ''' || v_cA1_NOMEPES || '''';"
EndIf
If ClsVersion("CLI_SOBRENOMEMAE") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEMAT")
	cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_NOMEMAT = ''' || v_cA1_NOMEMAT || '''';"
EndIf
If ClsVersion("CLI_SOBRENOMEPAI") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NOMEPAT")
	cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_NOMEPAT = ''' || v_cA1_NOMEPAT || '''';"
EndIf
If ClsVersion("CLI_CURP") .and. ClsFieldPos(RetSqlName("SA1"),"A1_CURP")
	cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_CURP = ''' || v_cA1_CURP || '''';"
EndIf
If ClsVersion("CLI_NROINT") .and. ClsFieldPos(RetSqlName("SA1"),"A1_NROINT")
	cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_NROINT = ''' || v_cA1_NROINT || '''';"
EndIf
If ClsVersion("CLI_CODMUN")
	cSQL += Chr(10) + "			v_cmd := v_cmd || ',A1_COD_MUN = ''' || v_cA1_COD_MUN || '''';"
EndIf
cSQL += Chr(10) + "			v_cmd := v_cmd || ' where A1_FILIAL = '''||v_cA1_FILIAL||''' and A1_COD = '''||v_cA1_COD||''' and A1_LOJA = '''||v_cA1_LOJA||''' and D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			-- Atualiza o registro da tabela INT_CLIENTE, para STATUS 2=Processado"
cSQL += Chr(10) + "			update INT_CLIENTE set CLI_STATUSIMPORT = '2'	where CLI_ID = p_nID;"
cSQL += Chr(10) + "		elsif (p_cOperacao = 'D') then --Exclusao"
cSQL += Chr(10) + "			/* Efetua a Exclusao Lógica */"
cSQL += Chr(10) + "			v_cmd := 'update ' || v_cTabela || ' set D_E_L_E_T_ = ''*'', R_E_C_D_E_L_ = R_E_C_N_O_';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' where A1_FILIAL = '''||v_cA1_FILIAL||''' and A1_COD = '''||v_cA1_COD||''' and A1_LOJA = '''||v_cA1_LOJA||''' and D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + "          "
cSQL += Chr(10) + "			-- Atualiza o registro da tabela INT_CLIENTE, para STATUS 2=Processado"
cSQL += Chr(10) + "			update INT_CLIENTE set CLI_STATUSIMPORT = '2'	where CLI_ID = p_nID;"
cSQL += Chr(10) + "		else"
cSQL += Chr(10) + "			update INT_CLIENTE set CLI_STATUSIMPORT = '3', CLI_OBSIMPORT = 'Opcao desconhecida inserida no campo [CLI_PROCIMPORT]'"
cSQL += Chr(10) + "			where CLI_ID = p_nID;"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + "	else"
cSQL += Chr(10) + "		-- Atualiza o registro da tabela INT_CLIENTE, informando a inconsistência existente"
cSQL += Chr(10) + "		update INT_CLIENTE set CLI_STATUSIMPORT = '3', CLI_OBSIMPORT = 'A tabela ['||v_cTabela||'] não existe. Verifique se a empresa informada no campo [CLI_COLIGADA] está correta.'"
cSQL += Chr(10) + "		where CLI_ID = p_nID;"
cSQL += Chr(10) + "	end if;"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "--Tratamento de erro"
cSQL += Chr(10) + "EXCEPTION"
cSQL += Chr(10) + "WHEN OTHERS THEN"
cSQL += Chr(10) + "		v_error := SQLCODE;"
cSQL += Chr(10) + "		v_erro_msg := SQLERRM;"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "		--Insere o log na tabela LOG_TRANSACTION"
cSQL += Chr(10) + "		pr_InsertLogTransaction (v_cmd,v_user,v_objname,v_error,v_cChave,'I',v_erro_msg);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "end pr_Cliente;"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografa a procedure³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := PxCCripOra(cSql)
ClsSqlApply("PR_CLIENTE",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_ContasReceber (Contas a Receber)     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 10/07/2008"
cSQL += Chr(10) + "-- Description:	Procedure - Efetua a inclusao na tabela INT_TITULO (tabela de integracao de Contas a Receber)"
cSQL += Chr(10) + "--              e SE1 (Contas a Receber) do Protheus"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "create or replace procedure pr_ContasReceber"
cSQL += Chr(10) + "("
cSQL += Chr(10) + "p_cOperacao varchar2,"
cSQL += Chr(10) + "p_nID int,"
cSQL += Chr(10) + "p_cEmpresa varchar2,"
cSQL += Chr(10) + "p_cE1_FILIAL varchar2,"
cSQL += Chr(10) + "p_cE1_PREFIXO varchar2,"
cSQL += Chr(10) + "p_cE1_NUM varchar2,"
cSQL += Chr(10) + "p_cE1_NRDOC varchar2,"
cSQL += Chr(10) + "p_nE1_IDLAN float,"
cSQL += Chr(10) + "p_cE1_PARCELA varchar2,"
cSQL += Chr(10) + "p_cE1_TIPO varchar2,"
cSQL += Chr(10) + "p_cE1_NATUREZ varchar2,"
cSQL += Chr(10) + "p_cE1_CLIENTE varchar2,"
cSQL += Chr(10) + "p_cE1_LOJA varchar2,"
cSQL += Chr(10) + "p_cE1_NOMCLI varchar2,"
cSQL += Chr(10) + "p_cE1_EMISSAO varchar2,"
cSQL += Chr(10) + "p_cE1_VENCTO varchar2,"
cSQL += Chr(10) + "p_cE1_VENCREA varchar2,"
cSQL += Chr(10) + "p_nE1_VALOR float,"
cSQL += Chr(10) + "p_cE1_BAIXA varchar2,"
cSQL += Chr(10) + "p_cE1_HIST varchar2,"
cSQL += Chr(10) + "p_cE1_CCD varchar2,"
cSQL += Chr(10) + "p_cE1_SITUACA varchar2,"
cSQL += Chr(10) + "p_nE1_SALDO float,"
cSQL += Chr(10) + "p_nE1_DECRESC float,"
cSQL += Chr(10) + "p_nE1_MULTA float,"
cSQL += Chr(10) + "p_nE1_MULTDIA float,"
cSQL += Chr(10) + "p_nE1_JUROS float,"
cSQL += Chr(10) + "p_nE1_VALLIQ float,"
cSQL += Chr(10) + "p_cE1_VENCORI varchar2,"
cSQL += Chr(10) + "p_nE1_VALJUR float,"
cSQL += Chr(10) + "p_nE1_PORCJUR float,"
cSQL += Chr(10) + "p_nE1_MOEDA float,"
cSQL += Chr(10) + "p_nE1_VLCRUZ float,"
cSQL += Chr(10) + "p_cE1_STATUS varchar2,"
cSQL += Chr(10) + "p_cE1_ORIGEM varchar2,"
cSQL += Chr(10) + "p_cE1_NUMRA varchar2,"
cSQL += Chr(10) + "p_nE1_VLBOLSA float,"
cSQL += Chr(10) + "p_nE1_IDAPLIC float,"
cSQL += Chr(10) + "p_nE1_VLMULTA float,"
cSQL += Chr(10) + "p_cE1_ITEMD varchar2, --Item contabil"
cSQL += Chr(10) + "p_cE1_CLVLDB varchar2, --Classe de valor"
cSQL += Chr(10) + "p_nE1_VLBOLP float,"
cSQL += Chr(10) + "p_cE1_PORTADO varchar2,"
cSQL += Chr(10) + "p_cE1_AGEDEP varchar2,"
cSQL += Chr(10) + "p_cE1_CONTA varchar2,"
cSQL += Chr(10) + "p_cE1_NUMBCO varchar2,"
cSQL += Chr(10) + "p_cE1_SERVICO varchar2,"
cSQL += Chr(10) + "p_nE1_IDBOLET float,"
cSQL += Chr(10) + "p_nE1_NUMINSC float,"
cSQL += Chr(10) + "p_nE1_PROCEL float"
If ClsVersion("TIT_VALORFIES")
	cSQL += ","
	cSQL += Chr(10) + "p_nE1_VLFIES float"
EndIf
If ClsVersion("TIT_TURMA")
	cSQL += ","
	cSQL += Chr(10) + "p_cE1_TURMA varchar2" 
EndIf
If ClsVersion("TIT_PRODUTO")
	cSQL += ","
	cSQL += Chr(10) + "p_cE1_PRODUTO varchar2"
EndIf
If ClsVersion("TIT_PLNPAG")
	cSQL += ","
	cSQL += Chr(10) + "p_cE1_PLNPAG varchar2"
EndIf
If ClsVersion("TIT_NENSINO")
	cSQL += ","
	cSQL += Chr(10) + "p_cE1_NIVENS float"
EndIf
cSQL += Chr(10) + "p_cGrupo varchar2,"
cSQL += Chr(10) + "p_cPRFilial varchar2 "
cSQL += Chr(10) + ")"
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "is "
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "v_cE1_FILIAL varchar2(12);"
cSQL += Chr(10) + "v_cE1_PREFIXO varchar2(3);"
cSQL += Chr(10) + "v_cE1_NUM varchar2(9);"
cSQL += Chr(10) + "v_cE1_NRDOC varchar2(23);"
cSQL += Chr(10) + "v_cE1_PARCELA varchar2(2);"
cSQL += Chr(10) + "v_cE1_TIPO varchar2(3);"
cSQL += Chr(10) + "v_cE1_NATUREZ varchar2(10);"
cSQL += Chr(10) + "v_cE1_CLIENTE varchar2("+ ClsTamX3("A1_COD") +");"
cSQL += Chr(10) + "v_cE1_LOJA varchar2(2);"
cSQL += Chr(10) + "v_cE1_NOMCLI varchar2(20);"
cSQL += Chr(10) + "v_cE1_EMISSAO varchar2(8);"
cSQL += Chr(10) + "v_cE1_VENCTO varchar2(8);"
cSQL += Chr(10) + "v_cE1_VENCREA varchar2(8);"
cSQL += Chr(10) + "v_cE1_BAIXA varchar2(8);"
cSQL += Chr(10) + "v_cE1_HIST varchar2(255);"
cSQL += Chr(10) + "v_cE1_CCD varchar2(9);"
cSQL += Chr(10) + "v_cE1_SITUACA varchar2(1);"
cSQL += Chr(10) + "v_cE1_VENCORI varchar2(8);"
cSQL += Chr(10) + "v_cE1_STATUS varchar2(1);"
cSQL += Chr(10) + "v_cE1_ORIGEM varchar2(8);"
cSQL += Chr(10) + "v_cE1_NUMRA varchar2(20);"
cSQL += Chr(10) + "v_cE1_ITEMD varchar2(9); --Item contabil"
cSQL += Chr(10) + "v_cE1_CLVLDB varchar2(9); --Classe de valor"
cSQL += Chr(10) + "v_cE1_PORTADO varchar2(3);"
cSQL += Chr(10) + "v_cE1_AGEDEP varchar2(5);"
cSQL += Chr(10) + "v_cE1_CONTA varchar2(10);"
cSQL += Chr(10) + "v_cE1_NUMBCO varchar2(20);"
cSQL += Chr(10) + "v_cE1_SERVICO varchar2(10);"
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "v_cE1_TURMA varchar2(20);"
EndIf
If ClsVersion("TIT_PRODUTO")
	cSQL += Chr(10) + "v_cE1_PRODUTO varchar2(15);"
EndIf
If ClsVersion("TIT_PLNPAG")
	cSQL += Chr(10) + "v_cE1_PLNPAG varchar2(10);"
EndIf
cSQL += Chr(10) + " "
cSQL += Chr(10) + "v_nRecno  nvarchar2(20);"
cSQL += Chr(10) + "v_nRecnoSE5  int;"
cSQL += Chr(10) + "v_cTabela varchar2(6);"
cSQL += Chr(10) + "v_cTablSE1 varchar2(6);"
cSQL += Chr(10) + "v_cTablSE5 varchar2(6);"
cSQL += Chr(10) + "--v_cTablSA6 varchar2(6);"
cSQL += Chr(10) + "v_cmd	    varchar2(3000) := ' ';"
cSQL += Chr(10) + "v_cSeqSE5 nvarchar2(2);"
cSQL += Chr(10) + "v_cE1_OK varchar2(2);"
cSQL += Chr(10) + "v_cE1_LOTE varchar2(4);"
cSQL += Chr(10) + "v_cE1_TIPOLIQ varchar2(3);"
cSQL += Chr(10) + "v_nValor float;"
cSQL += Chr(10) + "v_cTpDoc varchar2(2);"
cSQL += Chr(10) + "v_cHistMov varchar2(255);"
cSQL += Chr(10) + "v_cE5_RECPAG varchar2(1);"
cSQL += Chr(10) + "v_cE5_BANCO varchar2(3);"
cSQL += Chr(10) + "v_cE5_AGENCIA varchar2(5);"
cSQL += Chr(10) + "v_cE5_CONTA varchar2(10);"
cSQL += Chr(10) + "v_cE5_LOTE varchar2(4);"
cSQL += Chr(10) + "v_cE5_ARQCNAB varchar2(12);"
cSQL += Chr(10) + "v_cE5_CNABOC varchar2(2);"
cSQL += Chr(10) + "v_cFILIALSA6 varchar2(2);"
cSQL += Chr(10) + "v_qtd     number;"
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "--Variáveis para tratamento de log"
cSQL += Chr(10) + "v_user      varchar2(50)  := 'RM';"
cSQL += Chr(10) + "v_objname   varchar2(100) := 'Processamento efetuado pela rotina pr_ContasReceber';"
cSQL += Chr(10) + "v_error     number := 0;"
cSQL += Chr(10) + "v_erro_msg  varchar2(2000) := ' ';"
cSQL += Chr(10) + "v_cChave    nvarchar2(15);"
cSQL += Chr(10) + "v_cGrupo varchar2(2);"
cSQL += Chr(10) + "v_cPRFilial varchar2(12);"
cSQL += Chr(10) + "v_cEmpresa varchar2(2);"
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + " "  
cSQL += Chr(10) + "	--tratamento de log"
cSQL += Chr(10) + "	v_cChave := ltrim(rtrim(cast(p_nID as varchar2)));"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	If (p_cGrupo is not null) then"
cSQL += Chr(10) + "		v_cEmpresa = v_cGrupo;"
cSQL += Chr(10) + "		v_cE1_FILIAL = v_cPRFilial;"
cSQL += Chr(10) + "	Else"
cSQL += Chr(10) + "		v_cEmpresa = p_cEmpresa;"
cSQL += Chr(10) + "	End If;
cSQL += Chr(10)
cSQL += Chr(10) + "	-- Compoe o nome da tabela "
cSQL += Chr(10) + "	v_cTabela := rtrim(ltrim(v_cEmpresa));"
cSQL += Chr(10) + "	if (length(v_cTabela) = 1) then"
cSQL += Chr(10) + "		v_cTabela := '0' || v_cTabela;"
cSQL += Chr(10) + "	end if;"
cSQL += Chr(10) + "	v_cTablSE1 := 'SE1'||v_cTabela||'0';"
cSQL += Chr(10) + "	v_cTablSE5 := 'SE5'||v_cTabela||'0';"
cSQL += Chr(10) + "	--v_cTablSA6 := 'SA6'||v_cTabela||'0';"
cSQL += Chr(10) + " " 
cSQL += Chr(10) + "	--Verifica se a tabela existe "
cSQL += Chr(10) + "	v_cmd := 'select count(table_name) as qtd from ALL_TABLES where table_name = '''||v_cTablSE1||'''';"
cSQL += Chr(10) + "	EXECUTE IMMEDIATE v_cmd INTO v_qtd;"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "			--Busca a filial correta da SE1 (compartilhada ou exclusiva) "
cSQL += Chr(10) + "	pr_INT_XFILIAL(	v_cEmpresa, 'SE1', p_cE1_FILIAL, v_cE1_FILIAL);"
cSQL += Chr(10) + "	if v_qtd > 0 then"
cSQL += Chr(10) + "		"
cSQL += Chr(10) + "		v_cE1_NOMCLI := p_cE1_NOMCLI;"
cSQL += Chr(10) + "		v_cE1_HIST := p_cE1_HIST;"
cSQL += Chr(10) + "		"
cSQL += Chr(10) + "		if (p_cOperacao = 'I') or (p_cOperacao = 'U') then --Inclusao ou Alteracao"
cSQL += Chr(10) + "			--Busca a filial correta (compartilhada ou exclusiva) "
cSQL += Chr(10) + "			pr_INT_XFILIAL(	v_cEmpresa, 'SA6', p_cE1_FILIAL, v_cFILIALSA6);"
cSQL += Chr(10) + " "		        
cSQL += Chr(10) + "			-- Preenche com espacos em branco no final da variavel de acordo com o tamanho do campo"
cSQL += Chr(10) + "			v_cE1_FILIAL    := padr('E1_FILIAL', v_cE1_FILIAL, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_PREFIXO   := padr('E1_PREFIXO', p_cE1_PREFIXO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_NUM       := padr('E1_NUM', p_cE1_NUM, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_NRDOC     := RPAD(p_cE1_NRDOC,23,' ');"
cSQL += Chr(10) + "			v_cE1_PARCELA   := padr('E1_PARCELA', p_cE1_PARCELA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_TIPO      := padr('E1_TIPO', p_cE1_TIPO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_NATUREZ   := padr('E1_NATUREZ', p_cE1_NATUREZ, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_CLIENTE   := padr('E1_CLIENTE', p_cE1_CLIENTE, NULL, v_cTablSE1); "
cSQL += Chr(10) + "			v_cE1_LOJA      := padr('E1_LOJA', p_cE1_LOJA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_EMISSAO   := padr('E1_EMISSAO', p_cE1_EMISSAO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_VENCTO    := padr('E1_VENCTO', p_cE1_VENCTO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_VENCREA   := padr('E1_VENCREA', p_cE1_VENCREA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_BAIXA     := padr('E1_BAIXA', p_cE1_BAIXA, NULL,v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_CCD       := padr('E1_CCD', p_cE1_CCD, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_SITUACA   := padr('E1_SITUACA', p_cE1_SITUACA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_VENCORI   := padr('E1_VENCORI', p_cE1_VENCORI, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_STATUS    := padr('E1_STATUS', p_cE1_STATUS, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_ORIGEM    := padr('E1_ORIGEM', p_cE1_ORIGEM, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_NUMRA     := padr('E1_NUMRA', p_cE1_NUMRA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_ITEMD     := padr('E1_ITEMD', p_cE1_ITEMD, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_CLVLDB    := padr('E1_CLVLDB', p_cE1_CLVLDB, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_PORTADO   := padr('E1_PORTADO', p_cE1_PORTADO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_AGEDEP    := padr('E1_AGEDEP', p_cE1_AGEDEP, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_CONTA     := padr('E1_CONTA', p_cE1_CONTA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_NUMBCO    := padr('E1_NUMBCO', p_cE1_NUMBCO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_SERVICO   := padr('E1_SERVICO', p_cE1_SERVICO, NULL, v_cTablSE1);"
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "			v_cE1_TURMA     := padr('E1_TURMA', p_cE1_TURMA, NULL, v_cTablSE1);"
EndIf
cSQL += Chr(10) + " "
If ClsVersion("TIT_PRODUTO")
	cSQL += Chr(10) + "			v_cE1_PRODUTO := padr('E1_PRODUTO',p_cE1_PRODUTO, NULL, v_cTablSE1);"
EndIf	
If ClsVersion("TIT_PLNPAG")
	cSQL += Chr(10) + "			v_cE1_PLNPAG := padr('E1_PLNPAG',p_cE1_PLNPAG, NULL, v_cTablSE1);"
EndIf
cSQL += Chr(10) + " "					
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo E1_NOMCLI e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cE1_NOMCLI);"
cSQL += Chr(10) + "			v_cE1_NOMCLI := padr('E1_NOMCLI', v_cE1_NOMCLI, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			"
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo E1_HIST e faz o tratamento necessario para nao dar erro"
cSQL += Chr(10) + "			pr_INT_Aspas(v_cE1_HIST);"
cSQL += Chr(10) + "			v_cE1_HIST := padr('E1_HIST', v_cE1_HIST, NULL, v_cTablSE1);"
cSQL += Chr(10) + " "					
cSQL += Chr(10) + "		else"
cSQL += Chr(10) + "			-- Preenche com espacos em branco no final da variavel de acordo com o tamanho do campo"
cSQL += Chr(10) + "			v_cE1_FILIAL    := padr('E1_FILIAL', v_cE1_FILIAL, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_PREFIXO   := padr('E1_PREFIXO', p_cE1_PREFIXO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_NUM       := padr('E1_NUM', p_cE1_NUM, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_PARCELA   := padr('E1_PARCELA', p_cE1_PARCELA, NULL, v_cTablSE1);"
cSQL += Chr(10) + "			v_cE1_TIPO      := padr('E1_TIPO', p_cE1_TIPO, NULL, v_cTablSE1);"
cSQL += Chr(10) + "		end if; "
cSQL += Chr(10) + " "      
cSQL += Chr(10) + "		v_cE1_HIST := UPPER(v_cE1_HIST);"
cSQL += Chr(10) + "      "
cSQL += Chr(10) + "		if (p_cOperacao = 'I') then --Inclusao"
cSQL += Chr(10) + " "					
cSQL += Chr(10) + "			--Antes de inserir verifica se ainda nao existe o registro"
cSQL += Chr(10) + "			v_cmd := 'select count(E1_NUM) as qtd from '||v_cTablSE1||' where E1_FILIAL = '''||v_cE1_FILIAL||''' and E1_PREFIXO = '''||v_cE1_PREFIXO||''' and E1_NUM = '''||v_cE1_NUM||''' and E1_PARCELA = '''||v_cE1_PARCELA||''' and E1_TIPO = '''||v_cE1_TIPO||''' and D_E_L_E_T_ = '' '''; "
cSQL += Chr(10) + "          	EXECUTE IMMEDIATE v_cmd INTO v_qtd;"
cSQL += Chr(10) + "			if v_qtd  = 0 then --Verifica se ainda nao existe o registro na tabela SE1"
cSQL += Chr(10) + " "                    
cSQL += Chr(10) + "				--Seta a situacao do titulo para (0=Em Carteira)"
cSQL += Chr(10) + "				v_cE1_SITUACA := '0'; --0=Em Carteira"
cSQL += Chr(10) + "					"
cSQL += Chr(10) + "				--Busca o proximo recno disponivel"
cSQL += Chr(10) + "				v_cmd := 'select nvl(max(R_E_C_N_O_)+1,1) as MAXREC from '||v_cTablSE1;"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd INTO v_nRecno;"
cSQL += Chr(10) + " "							
cSQL += Chr(10) + "				--Verifica se o recno esta disponivel"
cSQL += Chr(10) + "				pr_TopConnVerif(v_nRecno, v_cTablSE1);"
cSQL += Chr(10) + " "              			
cSQL += Chr(10) + "				--Efetua a Inclusao"
cSQL += Chr(10) + "				v_cmd := 'insert into ' || v_cTablSE1;
cSQL += Chr(10) + "				v_cmd := v_cmd || ' (E1_FILIAL,E1_PREFIXO,E1_NUM,E1_NRDOC,E1_IDLAN,E1_PARCELA,E1_TIPO,E1_NATUREZ,';
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E1_CLIENTE,E1_LOJA,E1_NOMCLI,E1_EMISSAO,E1_VENCTO,E1_VENCREA,E1_VALOR,E1_BAIXA,';
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E1_HIST,E1_CCD,E1_SITUACA,E1_SALDO,E1_DECRESC,E1_SDDECRE,E1_MULTA,E1_MULTDIA,E1_JUROS,';
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E1_VALLIQ,E1_VENCORI,E1_VALJUR,E1_PORCJUR,E1_MOEDA,E1_VLCRUZ,E1_STATUS,E1_ORIGEM,';
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E1_NUMRA,E1_VLBOLSA,E1_IDAPLIC,E1_VLMULTA,E1_ITEMD,E1_CLVLDB,E1_VLBOLP,R_E_C_N_O_,';
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E1_PORTADO,E1_AGEDEP,E1_CONTA,E1_NUMBCO,E1_SERVICO,E1_IDBOLET,E1_NUMINSC, E1_PROCEL, E1_EMIS1';"
If ClsVersion("TIT_VALORFIES")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ',E1_VLFIES';"
EndIf
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ',E1_TURMA';"
EndIf
If ClsVersion("TIT_PRODUTO")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ',E1_PRODUTO';"
EndIf
If ClsVersion("TIT_PLNPAG")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ',E1_PLNPAG';"
EndIf
If ClsVersion("TIT_NENSINO")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ',E1_NIVENS';"
EndIf
cSQL += Chr(10) + "				v_cmd := v_cmd || ')';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ' values ('''||v_cE1_FILIAL||''','''||v_cE1_PREFIXO||''','''||v_cE1_NUM||''','''||v_cE1_NRDOC||'''';
cSQL += Chr(10) + "				v_cmd := v_cmd || ','||cast(p_nE1_IDLAN as varchar2)||','''||v_cE1_PARCELA||''','''||v_cE1_TIPO||''','''||v_cE1_NATUREZ||'''';
cSQL += Chr(10) + "				v_cmd := v_cmd || ','''||v_cE1_CLIENTE||''','''||v_cE1_LOJA||''','''||v_cE1_NOMCLI||''','''||v_cE1_EMISSAO||'''';
cSQL += Chr(10) + "				v_cmd := v_cmd || ','''||v_cE1_VENCTO||''','''||v_cE1_VENCREA||''','||replace(cast(p_nE1_VALOR as varchar2),',','.') ||','''||v_cE1_BAIXA||'''';
cSQL += Chr(10) + "				v_cmd := v_cmd || ','''||v_cE1_HIST||''','''||v_cE1_CCD||''','''||v_cE1_SITUACA||''','||replace(cast(p_nE1_SALDO as varchar2),',', '.')||'';
cSQL += Chr(10) + "				v_cmd := v_cmd || ','||replace(cast(p_nE1_DECRESC as varchar2), ',', '.')||','||replace(cast(p_nE1_DECRESC as varchar2),',', '.')||','||replace(cast(p_nE1_MULTA as varchar2), ',', '.')||','||replace(cast(p_nE1_MULTDIA as varchar2), ',', '.')||'';
cSQL += Chr(10) + "				v_cmd := v_cmd || ','||replace(cast(p_nE1_JUROS as varchar2),',','.')||','||replace(cast(p_nE1_VALLIQ as varchar2),',', '.')||','''||v_cE1_VENCORI||''','||replace(cast(p_nE1_VALJUR as varchar2), ',', '.')||'';
cSQL += Chr(10) + "				v_cmd := v_cmd || ','||replace(cast(p_nE1_PORCJUR as varchar2),',', '.')||','||cast(p_nE1_MOEDA as varchar2)||','||replace(cast(p_nE1_VLCRUZ as varchar2), ',','.')||','''||v_cE1_STATUS||'''';
cSQL += Chr(10) + "				v_cmd := v_cmd || ','''||v_cE1_ORIGEM||''','''||v_cE1_NUMRA||''','||replace(cast(p_nE1_VLBOLSA as varchar2), ',','.')||','||cast(p_nE1_IDAPLIC as varchar2)||'';
cSQL += Chr(10) + "				v_cmd := v_cmd || ','||replace(cast(p_nE1_VLMULTA as varchar2),',','.')||','''||v_cE1_ITEMD||''','''||v_cE1_CLVLDB||''','||replace(cast(p_nE1_VLBOLP as varchar2),',','.')||','||v_nRecno||'';
cSQL += Chr(10) + "				v_cmd := v_cmd || ','''||v_cE1_PORTADO||''','''||v_cE1_AGEDEP||''','''||v_cE1_CONTA||''','''||v_cE1_NUMBCO||''','''||v_cE1_SERVICO||''','||cast(p_nE1_IDBOLET as varchar2)||'';
cSQL += Chr(10) + "				v_cmd := v_cmd || ','||cast(p_nE1_NUMINSC as varchar2)||','||cast(p_nE1_PROCEL as varchar2) || ',' || v_cE1_EMISSAO ;"
If ClsVersion("TIT_VALORFIES")
	cSQL += Chr(10) + "				v_cmd := v_cmd ||  ',' || cast(p_nE1_VLFIES as varchar2) ;"
EndIf	
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ',''' || v_cE1_TURMA || '''';"                                                                               
EndIf
If ClsVersion("TIT_PRODUTO")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ',''' || v_cE1_PRODUTO || '''';"
EndIf
If ClsVersion("TIT_PLNPAG")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ',''' || v_cE1_PLNPAG || '''';"
EndIf
If ClsVersion("TIT_NENSINO")
	cSQL += Chr(10) + "				v_cmd := v_cmd || ',''' || p_cE1_NIVENS || '''';"
EndIf
cSQL += Chr(10) + "				v_cmd := v_cmd || ')';"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd;
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				if SQLCODE = 0 then"
cSQL += Chr(10) + "					--Atualiza o Status da tabela INT_TITULO para 2=Processado"
cSQL += Chr(10) + "      			update INT_TITULO set TIT_STATUSIMPORT = '2' where TIT_ID = p_nID ;"
cSQL += Chr(10) + "      			"
cSQL += Chr(10) + "					--Atualiza os saldos de credito na SA1"
cSQL += Chr(10) + "					if v_cE1_STATUS != 'B' then"
cSQL += Chr(10) + "						pr_ContabCredito( v_cEmpresa, v_cE1_FILIAL, v_cE1_CLIENTE);"
cSQL += Chr(10) + "					end if;"
cSQL += Chr(10) + "            else"
cSQL += Chr(10) + "					-- Atualiza o registro da tabela INT_TITULO, informando a inconsistência existente"
cSQL += Chr(10) + "					update INT_TITULO set TIT_STATUSIMPORT = '3', TIT_OBSIMPORT = 'Registro ja existente na tabela '||v_cTablSE1||'. Não é permitido incluir registro duplicado.'"
cSQL += Chr(10) + "					where TIT_ID = p_nID;"
cSQL += Chr(10) + "				end if;"
cSQL += Chr(10) + "			end if;"
cSQL += Chr(10) + "		elsif (p_cOperacao = 'U') then --Alteracao"
cSQL += Chr(10) + " "					
cSQL += Chr(10) + "			--Efetua a Alteracao"
cSQL += Chr(10) + "			v_cmd := 'update ' || v_cTablSE1 || ' set';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' E1_FILIAL = '''||v_cE1_FILIAL||''', E1_PREFIXO = '''||v_cE1_PREFIXO||''', E1_NUM = '''||v_cE1_NUM||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_NRDOC = '''||v_cE1_NRDOC||''', E1_IDLAN = '||cast(p_nE1_IDLAN as varchar2)||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_PARCELA = '''||v_cE1_PARCELA||''', E1_TIPO = '''||v_cE1_TIPO||''', E1_NATUREZ = '''||v_cE1_NATUREZ||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_CLIENTE = '''||v_cE1_CLIENTE||''', E1_LOJA = '''||v_cE1_LOJA||''', E1_NOMCLI = '''||v_cE1_NOMCLI||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_EMISSAO = '''||v_cE1_EMISSAO||''', E1_VENCTO = '''||v_cE1_VENCTO||''', E1_VENCREA = '''||v_cE1_VENCREA||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_VALOR = '||replace(cast(p_nE1_VALOR as varchar2),',','.')||', E1_BAIXA = '''||v_cE1_BAIXA||''', E1_HIST = '''||v_cE1_HIST||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_CCD = '''||v_cE1_CCD||''', E1_SALDO = '||replace(cast(p_nE1_SALDO as varchar2),',','.')||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_DECRESC = '||replace(cast(p_nE1_DECRESC as varchar2), ',', '.')||', E1_SDDECRE = '||replace(cast(p_nE1_DECRESC as varchar2),',','.')||', E1_MULTA = '||replace(cast(p_nE1_MULTA as varchar2),',','.')||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_MULTDIA = '||replace(cast(p_nE1_MULTDIA as varchar2),',','.')||', E1_JUROS = '||replace(cast(p_nE1_JUROS as varchar2),',','.')||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_VALLIQ = '||replace(cast(p_nE1_VALLIQ as varchar2), ',','.')||', E1_VENCORI = '''||v_cE1_VENCORI||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_VALJUR = '||replace(cast(p_nE1_VALJUR as varchar2), ',','.')||', E1_PORCJUR = '||replace(cast(p_nE1_PORCJUR as varchar2),',','.')||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_MOEDA = '||replace(cast(p_nE1_MOEDA as varchar2), ',','.')||', E1_VLCRUZ = '||replace(cast(p_nE1_VLCRUZ as varchar2), ',','.')||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_STATUS = '''||v_cE1_STATUS||''', E1_ORIGEM = '''||v_cE1_ORIGEM||''', E1_NUMRA = '''||v_cE1_NUMRA||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_VLBOLSA = '||replace(cast(p_nE1_VLBOLSA as varchar2),',','.')||', E1_IDAPLIC = '||cast(p_nE1_IDAPLIC as varchar2)||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_VLMULTA = '||replace(cast(p_nE1_VLMULTA as varchar2),',','.')||', E1_ITEMD = '''||v_cE1_ITEMD||''', E1_CLVLDB = '''||v_cE1_CLVLDB||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_VLBOLP = '||replace(cast(p_nE1_VLBOLP as varchar2), ',','.')||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_PORTADO = '''||v_cE1_PORTADO||''', E1_AGEDEP = '''||v_cE1_AGEDEP||''', E1_CONTA = '''||v_cE1_CONTA||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_NUMBCO = '''||v_cE1_NUMBCO||''', E1_SERVICO = '''||v_cE1_SERVICO||''', E1_IDBOLET = '||cast(p_nE1_IDBOLET as varchar2)||'';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_NUMINSC = '||cast(p_nE1_NUMINSC as varchar2)||', E1_PROCEL = '||cast(p_nE1_PROCEL as varchar2);"
If ClsVersion("TIT_VALORFIES")
	cSQL += Chr(10) + "			v_cmd := v_cmd || ', E1_VLFIES = '||cast(p_nE1_VLFIES as varchar2);"
EndIf
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "			v_cmd := v_cmd ||', E1_TURMA = '''||v_cE1_TURMA||'''';"
EndIf
cSQL += Chr(10) + "			v_cmd := v_cmd || ' where E1_FILIAL = '''||v_cE1_FILIAL||''' and E1_PREFIXO = '''||v_cE1_PREFIXO||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' and E1_NUM = '''||v_cE1_NUM||''' and E1_PARCELA = '''||v_cE1_PARCELA||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' and E1_TIPO = '''||v_cE1_TIPO||''' and D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "			if SQLCODE = 0 then"
cSQL += Chr(10) + "				--Atualiza o Status da tabela INT_TITULO para 2=Processado"
cSQL += Chr(10) + "				update INT_TITULO set TIT_STATUSIMPORT = '2' where TIT_ID = p_nID;"
cSQL += Chr(10) + "				--Atualiza os saldos de credito na SA1"
cSQL += Chr(10) + "				if v_cE1_STATUS != 'B' then"
cSQL += Chr(10) + "					pr_ContabCredito( v_cEmpresa, v_cE1_FILIAL, v_cE1_CLIENTE);"
cSQL += Chr(10) + "				end if;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "			end if;"
cSQL += Chr(10) + "		elsif (p_cOperacao = 'D') then --Exclusao (Apenas para titulos de Processo Seletivo)"
cSQL += Chr(10) + "			--Efetua a Exclusao Lógica"
cSQL += Chr(10) + "			v_cmd := 'update ' || v_cTablSE1 || ' set D_E_L_E_T_ = ''*'', R_E_C_D_E_L_ = R_E_C_N_O_';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' where E1_IDLAN = '||cast(p_nE1_IDLAN as varchar2)||'';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "			if SQLCODE = 0 then"
cSQL += Chr(10) + "				--Atualiza o Status da tabela INT_TITULO para 2=Processado"
cSQL += Chr(10) + "				update INT_TITULO set TIT_STATUSIMPORT = '2' where TIT_ID = p_nID;"
cSQL += Chr(10) + "			end if;"
cSQL += Chr(10) + "		elsif (p_cOperacao = 'C') then --Cancelamento do titulo atraves do Classis"
cSQL += Chr(10) + "			v_cE1_OK := ' ' ;"
cSQL += Chr(10) + "			v_cE1_LOTE := ' ' ;"
cSQL += Chr(10) + "			v_cE1_TIPOLIQ := ' ' ;"
cSQL += Chr(10) + "			--v_cE1_NUMBCO := ' ' ;"
cSQL += Chr(10) + "			v_cE1_STATUS := 'B'; --B=Baixado "
cSQL += Chr(10) + "			v_cE5_BANCO := ' ' ;"
cSQL += Chr(10) + "			v_cE5_AGENCIA := ' ' ;"
cSQL += Chr(10) + "			v_cE5_CONTA := ' ' ;"
cSQL += Chr(10) + "			v_cE5_LOTE := ' ' ;"
cSQL += Chr(10) + "			v_cE5_ARQCNAB := ' ' ;"
cSQL += Chr(10) + "			v_cE5_CNABOC := ' ' ;"
cSQL += Chr(10) + " "				 
cSQL += Chr(10) + "			-- Preenche com espacos em branco no final da variavel de acordo com o tamanho do campo "
cSQL += Chr(10) + "			v_cE1_FILIAL :=  padr('E1_FILIAL', v_cE1_FILIAL, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_PREFIXO :=   padr('E1_PREFIXO', p_cE1_PREFIXO, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_NUM :=   padr('E1_NUM', p_cE1_NUM, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_PARCELA :=   padr('E1_PARCELA', p_cE1_PARCELA, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_TIPO :=   padr('E1_TIPO', p_cE1_TIPO, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_CLIENTE :=   padr('E1_CLIENTE', p_cE1_CLIENTE, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_LOJA :=   padr('E1_LOJA', p_cE1_LOJA, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_OK :=  padr('E1_OK', v_cE1_OK, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_LOTE :=  padr('E1_LOTE', v_cE1_LOTE, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_TIPOLIQ :=  padr('E1_TIPOLIQ', v_cE1_TIPOLIQ, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_NUMBCO :=  padr('E1_NUMBCO', p_cE1_NUMBCO, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_NATUREZ :=  padr('E1_NATUREZ', p_cE1_NATUREZ, NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE5_BANCO :=  padr('E5_BANCO', v_cE5_BANCO, NULL, v_cTablSE5) ;"
cSQL += Chr(10) + "			v_cE5_AGENCIA :=  padr('E5_AGENCIA', v_cE5_AGENCIA, NULL, v_cTablSE5) ;"
cSQL += Chr(10) + "			v_cE5_CONTA :=  padr('E5_CONTA', v_cE5_CONTA, NULL, v_cTablSE5) ;"
cSQL += Chr(10) + "			v_cE5_LOTE :=  padr('E5_LOTE', v_cE5_LOTE, NULL, v_cTablSE5) ;"
cSQL += Chr(10) + "			v_cE5_ARQCNAB :=  padr('E5_ARQCNAB', v_cE5_ARQCNAB, NULL, v_cTablSE5) ;"
cSQL += Chr(10) + "			v_cE5_CNABOC :=  padr('E5_CNABOC', v_cE5_CNABOC, NULL, v_cTablSE5) ;"
cSQL += Chr(10) + "			v_cE1_BAIXA :=  padr('E1_BAIXA', nvl(p_cE1_BAIXA, ' '), NULL, v_cTablSE1) ;"
cSQL += Chr(10) + "			v_cE1_EMISSAO :=  padr('E1_EMISSAO', nvl(p_cE1_EMISSAO, ' '), NULL, v_cTablSE1) ;"
cSQL += Chr(10) + " "				 
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo E1_HIST e faz o tratamento necessario para nao dar erro "
cSQL += Chr(10) + "			pr_INT_Aspas(v_cE1_HIST);"
cSQL += Chr(10) + "			v_cE1_HIST := padr('E1_HIST', v_cE1_HIST, NULL, v_cTablSE1);"
cSQL += Chr(10) + " "				 
cSQL += Chr(10) + "			--Verifica se existe apostrofo no campo E1_NOMCLI e faz o tratamento necessario para nao dar erro "
cSQL += Chr(10) + "			pr_INT_Aspas(v_cE1_NOMCLI);"
cSQL += Chr(10) + "			v_cE1_NOMCLI := padr('E1_NOMCLI', v_cE1_NOMCLI, NULL, v_cTablSE1);"
cSQL += Chr(10) + " "			
cSQL += Chr(10) + "			--Atualiza a tabela SE1 baixando o titulo por DACAO"
cSQL += Chr(10) + "			v_cmd := 'update ' || v_cTablSE1 ;"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' set E1_OK = '''||v_cE1_OK||''', E1_BAIXA = '''||v_cE1_BAIXA||''', E1_LOTE = '''||v_cE1_LOTE||''', ' ;"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' E1_MOVIMEN = '''||v_cE1_EMISSAO||''', E1_DESCONT = '||replace(cast(p_nE1_VALOR as varchar2),',','.')||', ' ;"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' E1_MULTA = ''0'', E1_JUROS = ''0'', E1_CORREC = ''0'', ';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' E1_VALLIQ = ''0'', E1_SALDO = ''0'', E1_STATUS = '''||v_cE1_STATUS||''', ';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' E1_NUMBCO = '''||v_cE1_NUMBCO||''', E1_TIPOLIQ = '''||v_cE1_TIPOLIQ||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' where E1_FILIAL = '''||v_cE1_FILIAL||''' and E1_PREFIXO = '''||v_cE1_PREFIXO||''' and E1_NUM = '''||v_cE1_NUM||''' and E1_PARCELA = '''||v_cE1_PARCELA||''' and E1_TIPO = '''||v_cE1_TIPO||''' and D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + " "			
cSQL += Chr(10) + "			if SQLCODE = 0 then"
cSQL += Chr(10) + "				--Busca a Proxima sequencia de baixa"
cSQL += Chr(10) + "				v_cmd := '(select  nvl(MAX(E5_SEQ)+1,1) from '||v_cTablSE5;"
cSQL += Chr(10) + "				v_cmd := v_cmd || ' where E5_FILIAL = '''||v_cE1_FILIAL||''' and E5_PREFIXO = '''||v_cE1_PREFIXO||''' and E5_NUMERO = '''||v_cE1_NUM||'''';"
cSQL += Chr(10) + "				v_cmd := v_cmd || '  and E5_PARCELA = '''||v_cE1_PARCELA||''' and E5_TIPO = '''||v_cE1_TIPO||''' and E5_CLIFOR = '''||v_cE1_CLIENTE||'''';"
cSQL += Chr(10) + "				v_cmd := v_cmd || '  and E5_LOJA = '''||v_cE1_LOJA||''' and E5_TIPODOC IN (''CP'',''BA'',''VL'',''V2'',''LJ'') AND D_E_L_E_T_ = '' '') ';"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd into v_cSeqSE5;"
cSQL += Chr(10) + " "				
cSQL += Chr(10) + "				if ltrim(rtrim(v_cSeqSE5)) = 1 then"
cSQL += Chr(10) + "					v_cSeqSE5 := '0' || v_cSeqSE5 ;"
cSQL += Chr(10) + "				end if;"
cSQL += Chr(10) + "				--Gera registros na tabela SE5"
cSQL += Chr(10) + "				v_nValor   := p_nE1_VALOR ;"
cSQL += Chr(10) + "				v_cHistMov := 'Desconto s/Receb.Titulo';"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				if v_cE1_SITUACA IN ('2','7') then"
cSQL += Chr(10) + "					v_cTpDoc := 'D2'; "
cSQL += Chr(10) + "				else"
cSQL += Chr(10) + "					v_cTpDoc := 'DC' ;"
cSQL += Chr(10) + "				end if; "
cSQL += Chr(10) + "				if v_cE1_TIPO NOT IN ('RA ','NCC') then"
cSQL += Chr(10) + "					v_cE5_RECPAG := 'R';"
cSQL += Chr(10) + "				else"
cSQL += Chr(10) + "					v_cE5_RECPAG := 'P';"
cSQL += Chr(10) + "				end if;"
cSQL += Chr(10) + " "				
cSQL += Chr(10) + "				-- Busca o proximo recno disponivel da SE5 "
cSQL += Chr(10) + "				v_cmd := 'select nvl(max(R_E_C_N_O_)+1, 1) from '|| v_cTablSE5 ;"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd into v_nRecnoSE5 ;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				-- Verifica se o recno esta disponivel "
cSQL += Chr(10) + "				pr_TopConnVerif( v_nRecnoSE5, v_cTablSE5);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				v_cmd := 'INSERT INTO ' || v_cTablSE5;"
cSQL += Chr(10) + "				v_cmd := v_cmd || '(E5_FILIAL,E5_FILORIG,E5_BANCO,E5_AGENCIA,E5_CONTA,E5_DATA,E5_VALOR,E5_NATUREZ,E5_RECPAG,E5_LA,E5_TIPODOC,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E5_HISTOR,E5_LOTE,E5_PREFIXO,E5_NUMERO,E5_PARCELA,E5_TIPO,E5_SEQ,E5_CLIENTE,E5_CLIFOR,E5_LOJA,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E5_BENEF,E5_DTDIGIT,E5_MOTBX,E5_DTDISPO,E5_ARQCNAB,E5_CNABOC,R_E_C_N_O_)';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ' VALUES ' ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || '('''||v_cE1_FILIAL||''','''||v_cE1_FILIAL||''','''||v_cE5_BANCO||''','''||v_cE5_AGENCIA||''','''||v_cE5_CONTA||''', '''||v_cE1_BAIXA||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || replace(cast(v_nValor as varchar2),',','.')||','''||v_cE1_NATUREZ||''','''||v_cE5_RECPAG||''',''N'','''||v_cTpDoc||''','''||v_cHistMov||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cE5_LOTE||''','''||v_cE1_PREFIXO||''','''||v_cE1_NUM||''','''||v_cE1_PARCELA||''','''||v_cE1_TIPO||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cSeqSE5||''','''||v_cE1_CLIENTE||''','''||v_cE1_CLIENTE||''','''||v_cE1_LOJA||''','''||v_cE1_NOMCLI||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||to_char(sysdate, 'YYYYMMDD')||''',''CCL'','''||v_cE1_EMISSAO||''','''||v_cE5_ARQCNAB||''','''||v_cE5_CNABOC||''', '||cast(v_nRecnoSE5 as varchar2)||')';"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd ;"
cSQL += Chr(10) + " "				
cSQL += Chr(10) + "				v_nValor   := 0; "
cSQL += Chr(10) + "				v_cHistMov := v_cE1_HIST ;"
cSQL += Chr(10) + "				if v_cE1_SITUACA IN ('2','7') then"
cSQL += Chr(10) + "					v_cTpDoc := 'V2' ;"
cSQL += Chr(10) + "				else"
cSQL += Chr(10) + "					v_cTpDoc := 'BA';"
cSQL += Chr(10) + "				end if;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				-- Busca o proximo recno disponivel da SE5 "
cSQL += Chr(10) + "				v_cmd := 'select nvl(max(R_E_C_N_O_)+1, 1) from '||v_cTablSE5 ;"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd into v_nRecnoSE5 ;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				v_cmd := 'INSERT INTO ' || v_cTablSE5 ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || '(E5_FILIAL,E5_FILORIG,E5_BANCO,E5_AGENCIA,E5_CONTA,E5_DATA,E5_VALOR,E5_NATUREZ,E5_RECPAG,E5_LA,E5_TIPODOC,' ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E5_HISTOR,E5_LOTE,E5_PREFIXO,E5_NUMERO,E5_PARCELA,E5_TIPO,E5_SEQ,E5_CLIENTE,E5_CLIFOR,E5_LOJA,';"
cSQL += Chr(10) + "				v_cmd := v_cmd || 'E5_BENEF,E5_DTDIGIT,E5_MOTBX,E5_DTDISPO,E5_ARQCNAB,E5_CNABOC,E5_VLJUROS,E5_VLMULTA,E5_VLDESCO,E5_VLCORRE,R_E_C_N_O_)';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ' VALUES ' ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || '('''||v_cE1_FILIAL||''','''||v_cE1_FILIAL||''','''||v_cE5_BANCO||''','''||v_cE5_AGENCIA||''','''||v_cE5_CONTA||''', '''||v_cE1_BAIXA||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || replace(cast(v_nValor as varchar2),',','.')||','''||v_cE1_NATUREZ||''','''||v_cE5_RECPAG||''',''N'','''||v_cTpDoc||''','''||v_cHistMov||''',' ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cE5_LOTE||''','''||v_cE1_PREFIXO||''','''||v_cE1_NUM||''','''||v_cE1_PARCELA||''','''||v_cE1_TIPO||''',';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||v_cSeqSE5||''','''||v_cE1_CLIENTE||''','''||v_cE1_CLIENTE||''','''||v_cE1_LOJA||''','''||v_cE1_NOMCLI||''',' ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || ''''||to_char(sysdate, 'YYYYMMDD')||''',''CCL'','''||v_cE1_EMISSAO||''','''||v_cE5_ARQCNAB||''','''||v_cE5_CNABOC||''',' ;"
cSQL += Chr(10) + "				v_cmd := v_cmd || '0,0,'||replace(cast(p_nE1_VALOR as varchar2),',','.')||',0,'||cast(v_nRecnoSE5 as varchar2)||')' ;"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + " "				
cSQL += Chr(10) + "				if SQLCODE = 0 then"
cSQL += Chr(10) + "					--Atualiza o Status da tabela INT_TITULO para 2=Processado"
cSQL += Chr(10) + "					update INT_TITULO set TIT_STATUSIMPORT = '2' where TIT_ID = p_nID;"
cSQL += Chr(10) + "					--Atualiza os saldos de credito na SA1"
cSQL += Chr(10) + "					if v_cE1_STATUS <> 'B' then"
cSQL += Chr(10) + "						pr_ContabCredito(v_cEmpresa, v_cE1_FILIAL, v_cE1_CLIENTE);"
cSQL += Chr(10) + "					end if;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				end if; "
cSQL += Chr(10) + " "					
cSQL += Chr(10) + "			end if;"
cSQL += Chr(10) + " "				
cSQL += Chr(10) + "		else"
cSQL += Chr(10) + "			update INT_TITULO set TIT_STATUSIMPORT = '3', TIT_OBSIMPORT = 'Opcao desconhecida inserida no campo [TIT_PROCIMPORT]'"
cSQL += Chr(10) + "			where TIT_ID = p_nID;"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + "	else"
cSQL += Chr(10) + "		-- Atualiza o registro da tabela INT_TITULO, informando a inconsistência existente"
cSQL += Chr(10) + "		update INT_TITULO set TIT_STATUSIMPORT = '3', TIT_OBSIMPORT = 'A tabela ['||v_cTablSE1||'] não existe. Verifique se a empresa informada no campo [TIT_COLIGADA] está correta.'	"
cSQL += Chr(10) + "		where TIT_ID = p_nID;"
cSQL += Chr(10) + "	end if;"
cSQL += Chr(10) + " "  
cSQL += Chr(10) + "--Tratamento de erro"
cSQL += Chr(10) + "EXCEPTION"
cSQL += Chr(10) + "WHEN OTHERS THEN"
cSQL += Chr(10) + "  v_error := SQLCODE;"
cSQL += Chr(10) + "  v_erro_msg := SQLERRM;"
cSQL += Chr(10) + "  --Insere o log na tabela LOG_TRANSACTION"
cSQL += Chr(10) + "  pr_InsertLogTransaction (v_cmd,v_user,v_objname,v_error,v_cChave,'I',v_erro_msg);"
cSQL += Chr(10) + " "  
cSQL += Chr(10) + "end pr_ContasReceber;" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografa a procedure³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := PxCCripOra(cSql)
ClsSqlApply("PR_CONTASRECEBER",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_TiposDocumentos (Tipos de Documentos)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "create or replace procedure pr_TiposDocumentos"
cSQL += Chr(10) + "("
cSQL += Chr(10) + "	p_cOperacao	 varchar2, "
cSQL += Chr(10) + "	p_cEmpresa    varchar2,"
cSQL += Chr(10) + "	p_cFilial     varchar2,"
cSQL += Chr(10) + "	p_cCODTDOOld	 varchar2, "
cSQL += Chr(10) + "	p_cCODTDONew	 varchar2, "
cSQL += Chr(10) + "	p_cDescriOld	 varchar2, "
cSQL += Chr(10) + "	p_cDescriNew	 varchar2, "
cSQL += Chr(10) + "	p_nPAGREC	 int, "
cSQL += Chr(10) + "	p_nEDEVOLUCAO int"
cSQL += Chr(10) + ")"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "is"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 11/07/2008"
cSQL += Chr(10) + "-- Description:	Efetua a manutencao (Inclusao, Alteracao, Exclusao) na tabela FTDO (Tipos de Documentos)"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + " "
cSQL += Chr(10) + "v_cmd	        varchar2(2000) := ' ';"
cSQL += Chr(10) + "v_qtd         number;" 
cSQL += Chr(10) + "v_tableOrigem varchar2(6);"
cSQL += Chr(10) + "v_cCODTDOOld	varchar2(6);"
cSQL += Chr(10) + "v_cCODTDONew	varchar2(6);"
cSQL += Chr(10) + "v_cDescriOld	varchar2(40);"
cSQL += Chr(10) + "v_cDescriNew	varchar2(40);"
cSQL += Chr(10) + "v_cPAGREC     varchar2(10);"
cSQL += Chr(10) + "v_cEDEVOLUCAO varchar2(10);"  
cSQL += Chr(10) + "v_cEmpresa varchar(2);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "--Variáveis para tratamento de log"
cSQL += Chr(10) + "v_user      varchar2(55)  := 'PROTHEUS';"
cSQL += Chr(10) + "v_objname   varchar2(100) := 'Processamento efetuado pela rotina pr_TiposDocumentos';"
cSQL += Chr(10) + "v_error     number := 0;"
cSQL += Chr(10) + "v_erro_msg  varchar2(2000) := ' ';"
cSQL += Chr(10) + "v_cChave    nvarchar2(15);"
cSQL += Chr(10) + "v_dtproc	 varchar2(10) := TO_CHAR(sysdate, 'YYYYMMDD'); "
cSQL += Chr(10) + "v_hrproc	 varchar2(8) := TO_CHAR(sysdate,'HH24:MI:SS'); "
cSQL += Chr(10) + "v_cWhere varchar2(200) ;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + "	"
cSQL += Chr(10) + "	v_cCODTDOOld := rtrim(p_cCODTDOOld);"
cSQL += Chr(10) + "	v_cCODTDONew := rtrim(p_cCODTDONew);"
cSQL += Chr(10) + "	v_cDescriOld := rtrim(p_cDescriOld);"
cSQL += Chr(10) + "	v_cDescriNew := rtrim(p_cDescriNew);"
cSQL += Chr(10) + "	v_cChave     := v_cCODTDONew;"
cSQL += Chr(10) + "	v_cEmpresa   := ltrim(rtrim(cast(cast(p_cEmpresa as int) as varchar2)));"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "	if p_cOperacao = 'I' then --Efetua a Inclusao"
cSQL += Chr(10) + "			/* Antes de efetuar a inclusao, verifica se o registro ja existe na tabela */"
cSQL += Chr(10) + "			v_cmd := 'select count(CODTDO) ';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' from FTDO"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "			v_cmd := v_cmd || ' where CODCOLIGADA = '||v_cEmpresa||' and CODTDO = '''||v_cCODTDONew||'''';"
cSQL += Chr(10) + "      EXECUTE IMMEDIATE v_cmd INTO v_qtd;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "			if v_qtd = 0 then --Registro ainda nao existe, entao efetua a insercao "
cSQL += Chr(10) + "					v_cmd := 'insert into FTDO"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "					v_cmd := v_cmd || ' (CODCOLIGADA, CODTDO, DESCRICAO, PAGREC, EDEVOLUCAO,GERANUMDOC)';"
cSQL += Chr(10) + "					v_cmd := v_cmd || ' values ('||v_cEmpresa||','''||v_cCODTDONew||''', '''||v_cDescriNew||''', '||cast(p_nPAGREC as varchar2)||', '||cast(p_nEDEVOLUCAO as varchar2)||',0)';"
cSQL += Chr(10) + "					EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + "			end if;"
cSQL += Chr(10) + "	elsif p_cOperacao = 'U' then --Efetua a Alteracao"
cSQL += Chr(10) + "			v_qtd := 0; "
cSQL += Chr(10) + "        if v_cCODTDOOld <> v_cCODTDONew then --Se alterou a CHAVE, verifica se o registro podera ser alterado"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "        			--Antes de alterar, verifica se pode ser alterado esse registro"
cSQL += Chr(10) + "        			if (length(v_cEmpresa) = 1) then "
cSQL += Chr(10) + "        				v_tableOrigem := 'SX50'||v_cEmpresa||'0';"
cSQL += Chr(10) + "        			else"
cSQL += Chr(10) + "        				v_tableOrigem := 'SX5'||v_cEmpresa||'0';   "
cSQL += Chr(10) + "        			end if;"
cSQL += Chr(10) + "					v_cWhere := ' where CODCOLIGADA = '||v_cEmpresa||' and CODTDO = '''||v_cCODTDOOld||'''';"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "					/* Faz a verificacao na tabela FLAN */"
cSQL += Chr(10) + "					v_cmd := 'select count(CODTDO)' ;"
cSQL += Chr(10) + "					v_cmd := v_cmd || ' from FLAN"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "					v_cmd := v_cmd || ' where CODCOLIGADA = '||v_cEmpresa||' and CODTDO = '''||v_cCODTDOOld||'''';"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "          		EXECUTE IMMEDIATE v_cmd INTO v_qtd ;"
cSQL += Chr(10) + "					if v_qtd > 0 then"
cSQL += Chr(10) + "							pr_ReturnOperation( v_tableOrigem,'FLAN',v_cCODTDOOld,'CODTDO','',1,'05', v_cWhere, '2', 'U', v_cCODTDONew, v_cCODTDOOld, v_cDescriOld);"
cSQL += Chr(10) + "					else"
cSQL += Chr(10) + "						  /* Faz a verificacao na tabela SSERVICO */"
cSQL += Chr(10) + "							v_cmd := 'select count(CODTDO)' ;"
cSQL += Chr(10) + "							v_cmd := v_cmd || ' from SSERVICO"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "							v_cmd := v_cmd || ' where CODCOLIGADA = '||v_cEmpresa||' and CODTDO = '''||v_cCODTDOOld||'''';"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "				            EXECUTE IMMEDIATE v_cmd INTO v_qtd ;"
cSQL += Chr(10) + "							if v_qtd > 0 then"
cSQL += Chr(10) + "									pr_ReturnOperation( v_tableOrigem,'SSERVICO',v_cCODTDOOld,'CODTDO','',1,'05', v_cWhere, '2', 'U', v_cCODTDONew, v_cCODTDOOld, v_cDescriOld);"
cSQL += Chr(10) + "							else"
cSQL += Chr(10) + "								/* Faz a verificacao na tabela SPSPROCESSOSELETIVO */"
cSQL += Chr(10) + "									v_cmd := 'select count(CODTDO)';"
cSQL += Chr(10) + "									v_cmd := v_cmd || ' from SPSPROCESSOSELETIVO"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "									v_cmd := v_cmd || ' where CODCOLIGADA = '||v_cEmpresa||' and CODTDO = '''||v_cCODTDOOld||'''';"
cSQL += Chr(10) + "                  				EXECUTE IMMEDIATE v_cmd INTO v_qtd ;"
cSQL += Chr(10) + "									if v_qtd > 0 then"
cSQL += Chr(10) + "											pr_ReturnOperation( v_tableOrigem,'SPSPROCESSOSELETIVO',v_cCODTDOOld,'CODTDO','',1,'05', v_cWhere, '2', 'U', v_cCODTDONew, v_cCODTDOOld, v_cDescriOld);"
cSQL += Chr(10) + "								  	end if;"
cSQL += Chr(10) + "						  	end if;"
cSQL += Chr(10) + "				  	end if;"
cSQL += Chr(10) + " " 			
cSQL += Chr(10) + "      end if;    "
cSQL += Chr(10) + "		if v_qtd = 0 then --Pode Alterar"
cSQL += Chr(10) + "		   v_cmd := 'update FTDO"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "		   v_cmd := v_cmd  || ' set CODTDO = '''||v_cCODTDONew||''', DESCRICAO = '''||v_cDescriNew||''', PAGREC = '''||cast(p_nPAGREC as varchar2)||''', EDEVOLUCAO = '||cast(p_nEDEVOLUCAO as varchar2);"
cSQL += Chr(10) + "		   v_cmd := v_cmd  || ' where CODCOLIGADA = '||v_cEmpresa||' and CODTDO = '''||v_cCODTDOOld||'''';"
cSQL += Chr(10) + "       EXECUTE IMMEDIATE v_cmd ;"
cSQL += Chr(10) + "    	end if;"
cSQL += Chr(10) + "	elsif p_cOperacao = 'D' then --Efetua a Exclusao"
cSQL += Chr(10) + "				--Antes de excluir, verifica se pode ser excluido esse registro"
cSQL += Chr(10) + "        		if (length(v_cEmpresa) = 1) then "
cSQL += Chr(10) + "        			v_tableOrigem := 'SX50'||v_cEmpresa||'0';"
cSQL += Chr(10) + "        		else"
cSQL += Chr(10) + "        			v_tableOrigem := 'SX5'||v_cEmpresa||'0';   "
cSQL += Chr(10) + "        		end if;"
cSQL += Chr(10) + "				v_cWhere := ' where CODCOLIGADA = '||v_cEmpresa||' and CODTDO = '''||v_cCODTDOOld||'''';"
cSQL += Chr(10) + "	 "			
cSQL += Chr(10) + "				/* Faz a verificacao na tabela FLAN */"
cSQL += Chr(10) + "				v_cmd := 'select count(CODTDO)';"
cSQL += Chr(10) + "				v_cmd := v_cmd || ' from FLAN"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "				v_cmd := v_cmd || ' where CODCOLIGADA = '||v_cEmpresa||' and CODTDO = '''||v_cCODTDOOld||'''';"
cSQL += Chr(10) + "				EXECUTE IMMEDIATE v_cmd into v_qtd;"
cSQL += Chr(10) + "				if v_qtd > 0 then"
cSQL += Chr(10) + "						pr_ReturnOperation(v_tableOrigem,'FLAN',v_cCODTDOOld,'CODTDO','',1,'05', v_cWhere, '2', 'D');"
cSQL += Chr(10) + "				else"
cSQL += Chr(10) + "					/* Faz a verificacao na tabela SSERVICO */"
cSQL += Chr(10) + "						v_cmd := 'select  count(CODTDO)';"
cSQL += Chr(10) + "						v_cmd := v_cmd || ' from SSERVICO"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "						v_cmd := v_cmd || ' where CODCOLIGADA = '||v_cEmpresa||' and CODTDO = '''||v_cCODTDOOld||'''';"
cSQL += Chr(10) + "	          			EXECUTE IMMEDIATE v_cmd into v_qtd;"
cSQL += Chr(10) + "						if v_qtd > 0 then"
cSQL += Chr(10) + "								pr_ReturnOperation( v_tableOrigem,'SSERVICO',v_cCODTDOOld,'CODTDO','',1,'05', v_cWhere, '2', 'D');"
cSQL += Chr(10) + "						else"
cSQL += Chr(10) + "							/* Faz a verificacao na tabela SPSPROCESSOSELETIVO */"
cSQL += Chr(10) + "								v_cmd := 'select count(CODTDO)';"
cSQL += Chr(10) + "								v_cmd := v_cmd || ' from SPSPROCESSOSELETIVO"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "								v_cmd := v_cmd || ' where CODCOLIGADA = '||v_cEmpresa||' and CODTDO = '''||v_cCODTDOOld||'''';"
cSQL += Chr(10) + "	              				EXECUTE IMMEDIATE v_cmd into v_qtd;"
cSQL += Chr(10) + "	 "
cSQL += Chr(10) + "								if v_qtd > 0 then "
cSQL += Chr(10) + "										pr_ReturnOperation( v_tableOrigem,'SPSPROCESSOSELETIVO',v_cCODTDOOld,'CODTDO','',1,'05', v_cWhere, '2', 'D');"
cSQL += Chr(10) + "							  	end if;"
cSQL += Chr(10) + "					  	end if;"
cSQL += Chr(10) + "	 "			
cSQL += Chr(10) + "				    if v_Qtd = 0 then --Pode excluir"
cSQL += Chr(10) + "						   v_cmd := 'delete from FTDO"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "						   v_cmd := v_cmd  || ' where CODCOLIGADA = '||v_cEmpresa||' and CODTDO = '''||v_cCODTDOOld||'''';"
cSQL += Chr(10) + "						   EXECUTE IMMEDIATE v_cmd ; --Executa a Exclusao"
cSQL += Chr(10) + "	 "					
cSQL += Chr(10) + "						end if;"
cSQL += Chr(10) + "					end if;"
cSQL += Chr(10) + "	end if;" 
cSQL += Chr(10) + "	if (p_cOperacao = 'I') or (v_Qtd = 0 and (p_cOperacao = 'U' OR p_cOperacao = 'D')) then"
cSQL += Chr(10) + "				--Transação de Log - gravação da tabela LOG_TRANSACTION "
cSQL += Chr(10) + "        v_error := SQLCODE;"
cSQL += Chr(10) + "        v_erro_msg := SQLERRM;"
cSQL += Chr(10) + "				pr_InsertLogTransaction( v_cmd,v_user,v_objname,v_error,v_cChave,'D',v_erro_msg);"
cSQL += Chr(10) + "	end if;"
cSQL += Chr(10) + "  COMMIT;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "--Tratamento de erro"
cSQL += Chr(10) + "EXCEPTION"
cSQL += Chr(10) + "WHEN OTHERS THEN"
cSQL += Chr(10) + "  v_error := SQLCODE;"
cSQL += Chr(10) + "  v_erro_msg := SQLERRM;"
cSQL += Chr(10) + "  "
cSQL += Chr(10) + "  --Insere o log na tabela LOG_TRANSACTION"
cSQL += Chr(10) + "  pr_InsertLogTransaction (v_cmd,v_user,v_objname,v_error,v_cChave,'I',v_erro_msg);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "end pr_TiposDocumentos;"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografa a procedure³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := PxCCripOra(cSql)
ClsSqlApply("PR_TIPOSDOCUMENTOS",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_Titulacao (Titulacao) 					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "create or replace procedure pr_Titulacao"
cSQL += Chr(10) + "("
cSQL += Chr(10) + "p_cOperacao	 varchar2,"
cSQL += Chr(10) + "p_cEmpresa    varchar2,"
cSQL += Chr(10) + "p_cFilial     varchar2,"
cSQL += Chr(10) + "p_cTitulaOld	 varchar2,"
cSQL += Chr(10) + "p_cTitulaNew	 varchar2,"
cSQL += Chr(10) + "p_cDescriOld	 varchar2,"
cSQL += Chr(10) + "p_cDescriNew	 varchar2"
cSQL += Chr(10) + ")"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "is"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Alberto Deviciente"
cSQL += Chr(10) + "-- Create date: 19/05/2008"
cSQL += Chr(10) + "-- Description:	Efetua a manutencao (Inclusao, Alteracao, Exclusao) na tabela STITULACAO (Titulacao)"
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + " "
cSQL += Chr(10) + "v_cmd           varchar2(1000) := ' ';"
cSQL += Chr(10) + "v_qtd           number;"
cSQL += Chr(10) + "v_tableOrigem   varchar2(6);"
cSQL += Chr(10) + "v_cTitulaOld    varchar2(6);"
cSQL += Chr(10) + "v_cTitulaNew    varchar2(6);"
cSQL += Chr(10) + "v_cDescriOld    varchar2(40);"
cSQL += Chr(10) + "v_cDescriNew    varchar2(40);"
cSQL += Chr(10) + "v_nCodTitula    int;"
cSQL += Chr(10) + "v_cEmpresa      varchar2(2); "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "--Variáveis para tratamento de log"
cSQL += Chr(10) + "v_user          varchar2(55)  := 'PROTHEUS';"
cSQL += Chr(10) + "v_objname       varchar2(100) := 'Processamento efetuado pela rotina pr_Titulacao';"
cSQL += Chr(10) + "v_error         number := 0;"
cSQL += Chr(10) + "v_erro_msg      varchar2(2000) := ' ';"
cSQL += Chr(10) + "v_cChave        nvarchar2(15);"
cSQL += Chr(10) + "v_dtproc        varchar2(10) := TO_CHAR(sysdate, 'YYYYMMDD'); "
cSQL += Chr(10) + "v_hrproc        varchar2(8) := TO_CHAR(sysdate,'HH24:MI:SS'); "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	v_qtd := 0;"
cSQL += Chr(10) + "	v_cTitulaOld	:= rtrim(p_cTitulaOld);"
cSQL += Chr(10) + "	v_cTitulaNew	:= rtrim(p_cTitulaNew);"
cSQL += Chr(10) + "	v_cDescriOld	:= rtrim(p_cDescriOld);"
cSQL += Chr(10) + "	v_cDescriNew	:= rtrim(p_cDescriNew);"
cSQL += Chr(10) + "	v_nCodTitula  := cast(v_cTitulaNew as smallint);"
cSQL += Chr(10) + "	v_cChave      := v_cTitulaNew;"
cSQL += Chr(10) + "	v_cEmpresa    := cast(cast(p_cEmpresa as int) as varchar2);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	--Se nome for maior que 15 caracteres, entao truca em 15 posicoes
cSQL += Chr(10) + "	If length(v_cDescriNew) > 15 then
cSQL += Chr(10) + "		v_cDescriNew := substr(v_cDescriNew,1,15);
cSQL += Chr(10) + "	End If;
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	if p_cOperacao = 'I' then --Efetua a Inclusao"
cSQL += Chr(10) + "		/* Antes de efetuar a inclusao, verifica se o registro ja existe na tabela */"
cSQL += Chr(10) + "		v_cmd := 'select count(CODTITULACAO) as qtd';"
cSQL += Chr(10) + "		v_cmd := v_cmd || ' from STITULACAO"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "		v_cmd := v_cmd || ' where CODTITULACAO = '''||v_cTitulaNew||'''';"
cSQL += Chr(10) + "		EXECUTE IMMEDIATE v_cmd INTO v_qtd;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "		if v_qtd = 0 then  --Registro ainda nao existe, entao efetua a insercao "
cSQL += Chr(10) + "			v_cmd := 'insert into STITULACAO"+ PxCRetLink() +" (CODTITULACAO,NOME) values ' ;"
cSQL += Chr(10) + "			v_cmd := v_cmd || '('||v_cTitulaNew||','''||v_cDescriNew||''')';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + "	elsif p_cOperacao = 'U' then --Efetua a Alteracao"
cSQL += Chr(10) + "		if v_cTitulaOld != v_cTitulaNew then --Se alterou a CHAVE, verifica se o registro podera ser alterado"
cSQL += Chr(10) + "        	if (length(v_cEmpresa) = 1) then "
cSQL += Chr(10) + "        		v_tableOrigem := 'SX50'||v_cEmpresa||'0';"
cSQL += Chr(10) + "        	else"
cSQL += Chr(10) + "        		v_tableOrigem := 'SX5'||v_cEmpresa||'0';   "
cSQL += Chr(10) + "        	end if;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "			/* Faz a verificacao na tabela SPROFESSOR */"
cSQL += Chr(10) + "			v_cmd := 'select count(CODTITULACAO)';"
cSQL += Chr(10) + "			v_cmd := v_cmd || ' from SPROFESSOR"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "			v_cmd := v_cmd || ' where CODTITULACAO = '''||v_cTitulaOld||'''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd into v_qtd;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "			if v_qtd > 0 then"
cSQL += Chr(10) + "				pr_ReturnOperation( v_tableOrigem,'SPROFESSOR',v_nCodTitula,'CODTITULACAO',' ',1,'FF' );"
cSQL += Chr(10) + "			end if;"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "		if v_Qtd = 0 then --Pode Alterar"
cSQL += Chr(10) + "			v_cmd := 'update STITULACAO"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "			v_cmd := v_cmd  || ' set CODTITULACAO = '''||v_cTitulaNew||''', NOME = '''||v_cDescriNew||'''';"
cSQL += Chr(10) + "			v_cmd := v_cmd  || ' where CODTITULACAO = '''||v_cTitulaOld||'''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + "	elsif p_cOperacao = 'D' then --Efetua a Exclusao"
cSQL += Chr(10) + "     if (length(v_cEmpresa) = 1) then "
cSQL += Chr(10) + "     	v_tableOrigem := 'SX50'||v_cEmpresa||'0';"
cSQL += Chr(10) + "     else"
cSQL += Chr(10) + "     	v_tableOrigem := 'SX5'||v_cEmpresa||'0';   "
cSQL += Chr(10) + "     end if;"
cSQL += Chr(10) + "		/* Faz a verificacao na tabela SPROFESSOR */"
cSQL += Chr(10) + "		v_cmd := 'select count(CODTITULACAO)';"
cSQL += Chr(10) + "		v_cmd := v_cmd || ' from SPROFESSOR"+ PxCRetLink() +"';"
cSQL += Chr(10) + "		v_cmd := v_cmd || ' where CODTITULACAO = '''||v_cTitulaOld||'''';"
cSQL += Chr(10) + "		EXECUTE IMMEDIATE v_cmd into v_qtd;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "		if v_qtd > 0 then"
cSQL += Chr(10) + "			pr_ReturnOperation( v_tableOrigem,'SPROFESSOR',v_nCodTitula,'CODTITULACAO',' ',1,'FF' );"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "		if v_Qtd = 0 then --Pode excluir"
cSQL += Chr(10) + "			v_cmd := 'delete from STITULACAO"+ PxCRetLink() +"'; "
cSQL += Chr(10) + "			v_cmd := v_cmd  || ' where CODTITULACAO = '''||v_cTitulaOld||'''';"
cSQL += Chr(10) + "			EXECUTE IMMEDIATE v_cmd;"
cSQL += Chr(10) + "		end if;"
cSQL += Chr(10) + "	end if;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	if (p_cOperacao = 'I') or (v_Qtd = 0 and (p_cOperacao = 'U' OR p_cOperacao = 'D')) then"
cSQL += Chr(10) + "		--Transação de Log - gravação da tabela LOG_TRANSACTION "
cSQL += Chr(10) + "		pr_InsertLogTransaction( v_cmd,v_user,v_objname,v_error,v_cChave,'D',v_erro_msg);"
cSQL += Chr(10) + "	end if;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "	COMMIT;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "--Tratamento de erro"
cSQL += Chr(10) + "EXCEPTION"
cSQL += Chr(10) + "WHEN OTHERS THEN"
cSQL += Chr(10) + "v_error := SQLCODE;"
cSQL += Chr(10) + "v_erro_msg := SQLERRM;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "--Insere o log na tabela log_transaction"
cSQL += Chr(10) + "pr_InsertLogTransaction( v_cmd,v_user,v_objname,v_error,v_cChave,'U',v_erro_msg);"
cSQL += Chr(10) + "end pr_Titulacao;"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografa a procedure³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := PxCCripOra(cSql)
ClsSqlApply("PR_TITULACAO",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_ContabCredito Oracle                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "-- ============================================================================================"
cSQL += Chr(10) + "-- Author:		Cesar A. Bianchi "
cSQL += Chr(10) + "-- Create date: 20/01/2009"
cSQL += Chr(10) + "-- Description: Procedure - Realiza a contabilização dos titulos que o cliente possui em aberto "
cSQL += Chr(10) + "--              para alimentacao e controle dos campos de limites financeiros"
cSQL += Chr(10) + "--              A1_MSALDO, A1_SALFIN, A1_SALDUP, A1_SALDUPM, A1_SALFINM "
cSQL += Chr(10) + "-- ============================================================================================"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "create or replace procedure pr_ContabCredito ( "
cSQL += Chr(10) + "--Parametros da procedure"
cSQL += Chr(10) + "p_cEmpresa	varchar2,"
cSQL += Chr(10) + "p_cFilial    varchar2,"
cSQL += Chr(10) + "p_cCodCli	varchar2 --Tamanho padrao da A1_COD"
cSQL += Chr(10) + ")"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "is "
cSQL += Chr(10) + " "
cSQL += Chr(10) + "--Variaveis da procedure"
cSQL += Chr(10) + "v_cEmpresa varchar2(2);"
cSQL += Chr(10) + "v_nMSALDO	float ;"
cSQL += Chr(10) + "v_nSALFIN	float;"
cSQL += Chr(10) + "v_nSALDUP	float;"
cSQL += Chr(10) + "v_nSALFINM	float;"
cSQL += Chr(10) + "v_nSALDUPM	float;"
cSQL += Chr(10) + "v_cTablSE1	varchar2(6);"
cSQL += Chr(10) + "v_cTablSES	varchar2(6);"
cSQL += Chr(10) + "v_cTablSA1	varchar2(6);"
cSQL += Chr(10) + "v_cFilSE1	varchar2(12);"
cSQL += Chr(10) + "v_cFilSES	varchar2(12);"
cSQL += Chr(10) + "v_cFilSA1	varchar2(12);"
cSQL += Chr(10) + "v_cmd		varchar2(3000);"
cSQL += Chr(10) + " "    
cSQL += Chr(10) + "--Variáveis para tratamento de log"
cSQL += Chr(10) + "v_user      varchar2(50)  := 'RM';"
cSQL += Chr(10) + "v_objname   varchar2(100) := 'Processamento efetuado pela rotina pr_ContabCredito';"
cSQL += Chr(10) + "v_error     number := 0;"
cSQL += Chr(10) + "v_erro_msg  varchar2(2000) := ' ';"
cSQL += Chr(10) + "v_cChave    nvarchar2(15) := p_cCodCli; "
cSQL += Chr(10) + "begin"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "     --Monta os nomes das tabelas conforme empresa em execucao"
cSQL += Chr(10) + "     v_cEmpresa := rtrim(ltrim(p_cEmpresa)) ; "
cSQL += Chr(10) + "     if (length(v_cEmpresa) = 1) then "
cSQL += Chr(10) + "       v_cEmpresa := '0' || v_cEmpresa ;"
cSQL += Chr(10) + "     end if;"
cSQL += Chr(10) + "     v_cTablSE1 := 'SE1'||v_cEmpresa||'0' ;"
cSQL += Chr(10) + "     v_cTablSES := 'SES'||v_cEmpresa||'0';"
cSQL += Chr(10) + "     v_cTablSA1 := 'SA1'||v_cEmpresa||'0';"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "     --Define as filiais das tabelas utilizadas (compartilhadas ou exclusivas)"
cSQL += Chr(10) + "     pr_INT_XFILIAL(p_cEmpresa, 'SE1', p_cFilial, v_cFilSE1);"
cSQL += Chr(10) + "     pr_INT_XFILIAL(p_cEmpresa, 'SES', p_cFilial, v_cFilSES);"
cSQL += Chr(10) + "     pr_INT_XFILIAL(p_cEmpresa, 'SA1', p_cFilial, v_cFilSA1);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "     --Define o valor do maior saldo (titulo) do cliente em aberto - (A1_MSALDO)"
cSQL += Chr(10) + "     v_cmd := ' SELECT MAX(SE1.E1_SALDO) FROM ' || v_cTablSE1 || ' SE1 ' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' WHERE SE1.E1_FILIAL = ''' || v_cFilSE1 || '''';"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND SE1.E1_CLIENTE = ''' || p_cCodCli || '''';"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND SE1.E1_STATUS <> ''B''' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND SE1.D_E_L_E_T_ = '' ''' ;"
cSQL += Chr(10) + "     EXECUTE IMMEDIATE v_cmd into v_nMSALDO ;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "     --Define o valor do saldo acumulado dos titulos do cliente - (A1_SALDUP)"
cSQL += Chr(10) + "     v_cmd := 'SELECT NVL(SUM(SE1.E1_SALDO),0) FROM ' || v_cTablSE1 || ' SE1 ' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' WHERE SE1.E1_FILIAL = ''' || v_cFilSE1 || '''' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND SE1.E1_CLIENTE = ''' || p_cCodCli || '''';"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND SE1.E1_STATUS <> ''B''';"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND SE1.D_E_L_E_T_ = '' ''' ;"
cSQL += Chr(10) + "	    EXECUTE IMMEDIATE v_cmd into v_nSALDUP;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "     --Define o valor do saldo acumulado dos titulos do cliente em MOEDA FORTE - (A1_SALDUPM)"
cSQL += Chr(10) + "     --Moeda forte sempre é igual a moeda corrente pois nao existem clientes educacionais fora do BRASIL"
cSQL += Chr(10) + "     v_nSALDUPM := v_nSALDUP;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "     --Define o valor do saldo acumulado dos titulos que incidem no limite de credito secundario (A1_SALFIN)"
cSQL += Chr(10) + "     v_cmd := 'SELECT  NVL(SUM(SE1.E1_SALDO),0) FROM ' || v_cTablSE1 || ' SE1, ' || v_cTablSES || ' SES ';"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' WHERE SE1.E1_FILIAL = ''' || v_cFilSE1 || '''' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND SES.ES_FILIAL = ''' || v_cFilSES || '''';"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND SE1.E1_CLIENTE = ''' || p_cCodCli || '''' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND SE1.E1_STATUS <> ''B''';"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND SE1.E1_TIPO = SES.ES_TIPO ' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND SES.ES_SALDUP = ''2''' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND SE1.D_E_L_E_T_ = '' ''' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND SES.D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "     EXECUTE IMMEDIATE v_cmd into v_nSALFIN ;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "     --Define o valor do saldo acumulado dos titulos que incidem no limite de credito secundario em MOEDA FORTE (A1_SALFINM)"
cSQL += Chr(10) + "     --Moeda forte sempre é igual a moeda corrente pois nao existem clientes educacionais fora do BRASIL"
cSQL += Chr(10) + "     v_nSALFINM := v_nSALFIN;"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "     --Atualiza a SA1 com os valores contabilizados acima."
cSQL += Chr(10) + "     v_cmd := 'UPDATE ' || v_cTablSA1 || ' SET ';"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' A1_MSALDO = '  || replace(cast(v_nMSALDO as varchar2),',','.')  || ' , ' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' A1_SALFIN = '  || replace(cast(v_nSALFIN as varchar2),',','.')  || ' , ' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' A1_SALFINM = ' || replace(cast(v_nSALFINM as varchar2),',','.') || ' , ' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' A1_SALDUP = '  || replace(cast(v_nSALDUP as varchar2),',','.')  || ' , ' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' A1_SALDUPM = ' || replace(cast(v_nSALDUPM as varchar2),',','.') ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' WHERE A1_FILIAL = ''' || v_cFilSA1 || '''';"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND A1_COD = ''' ||  p_cCodCli || '''' ;"
cSQL += Chr(10) + "     v_cmd := v_cmd || ' AND D_E_L_E_T_ = '' ''' ;"
cSQL += Chr(10) + "     EXECUTE IMMEDIATE v_cmd ; "
cSQL += Chr(10) + " "             
cSQL += Chr(10) + "--Tratamento de erro"
cSQL += Chr(10) + "EXCEPTION"
cSQL += Chr(10) + "WHEN OTHERS THEN"
cSQL += Chr(10) + "  v_error := SQLCODE;"
cSQL += Chr(10) + "  v_erro_msg := SQLERRM;"
cSQL += Chr(10) + "  --Insere o log na tabela LOG_TRANSACTION"
cSQL += Chr(10) + "  pr_InsertLogTransaction (v_cmd,v_user,v_objname,v_error,v_cChave,'I',v_erro_msg);"
cSQL += Chr(10) + " "
cSQL += Chr(10) + "end pr_ContabCredito ; "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografa a procedure³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := PxCCripOra(cSql)
ClsSqlApply("PR_CONTABCREDITO",cSQL,PROC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure pr_CalcDescontoCond Oracle              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "-- ========================================================================================================"
cSQL += Chr(10) + "-- |Author:         Cesar A. Bianchi                                                                      |"
cSQL += Chr(10) + "-- |Date:           12/08/2010                                                                            |"
cSQL += Chr(10) + "-- |Description:	Alimenta os campos de desconto condicional (E1_DESC1, E1_DESC2 e E1_DESC3 quando o ti-|"
cSQL += Chr(10) + "-- |            	tutlo gerado pertencer a um plano de pagamento que possua cadastro de descontos condi-|"
cSQL += Chr(10) + "-- |                cionais dentro do Microsiga Protheus.                                                 |"
cSQL += Chr(10) + "-- ========================================================================================================"
cSQL += Chr(10) + 'CREATE OR REPLACE PROCEDURE "PR_CALCDESCONTOCOND"'
cSQL += Chr(10) + "("
cSQL += Chr(10) + "    --Declaracao parametros"
cSQL += Chr(10) + "    p_cEmpresa varchar2,"
cSQL += Chr(10) + "    p_nColigada int,"
cSQL += Chr(10) + "    p_nID int,"
cSQL += Chr(10) + "    p_cOperacao varchar2,"
cSQL += Chr(10) + "    p_cE1_FILIAL varchar2,"
cSQL += Chr(10) + "    p_cE1_PREFIXO varchar2,"
cSQL += Chr(10) + "    p_cE1_NUM varchar2,"
cSQL += Chr(10) + "    p_cE1_PARCELA varchar2,"
cSQL += Chr(10) + "    p_cE1_TIPO varchar2,"
cSQL += Chr(10) + "    p_nE1_IDLAN int,"
cSQL += Chr(10) + "    p_cE1_NUMRA varchar2,"
If ClsVersion("TIT_TURMA")
	cSQL += Chr(10) + "    p_cE1_TURMA varchar2,"
EndIf
cSQL += Chr(10) + "    p_cIDPARCELA int,"
cSQL += Chr(10) + "    p_cGrupo varchar2,"
cSQL += Chr(10) + "    p_cPRfilial varchar2"
cSQL += Chr(10) + ")"
cSQL += Chr(10) + "is"
cSQL += Chr(10) + "    --Declaracao de variaveis"
cSQL += Chr(10) + "    v_cQuery varchar(3000);"
cSQL += Chr(10) + "    v_nRecno varchar(20);"
cSQL += Chr(10) + "    v_nIdPerlet int;"
cSQL += Chr(10) + "    v_cCodPlnPgt varchar2(10);"
cSQL += Chr(10) + "    v_nExistFRH int;"
cSQL += Chr(10) + "    v_nExistPln int;"
cSQL += Chr(10) + "    v_nExistFld int;"
cSQL += Chr(10) + "    v_nE1_DESC1 float;"
cSQL += Chr(10) + "    v_nE1_DESC2 float;"
cSQL += Chr(10) + "    v_nE1_DESC3 float;"
cSQL += Chr(10) + "    v_cE1_DATAD1 varchar2(8);"
cSQL += Chr(10) + "    v_cE1_DATAD2 varchar2(8);"
cSQL += Chr(10) + "    v_cE1_DATAD3 varchar2(8);"
cSQL += Chr(10) + "    v_nExistParc int;"
cSQL += Chr(10) + "    v_cE1_FILIAL varchar2(12);"
cSQL += Chr(10) + "	  v_cGrupo varchar2(2);"
cSQL += Chr(10) + "    v_cPRFilial varchar2(12);"
cSQL += Chr(10) + "    v_cEmpresa varchar2(12);"
cSQL += Chr(10) 
cSQL += Chr(10) + "    Begin"
cSQL += Chr(10)  
cSQL += Chr(10) + "	If (p_cGrupo is not null) then"
cSQL += Chr(10) + "		v_cEmpresa = v_cGrupo;"
cSQL += Chr(10) + "	Else"
cSQL += Chr(10) + "		v_cEmpresa = p_cEmpresa;"
cSQL += Chr(10) + "	End If;
cSQL += Chr(10) + "        --Busca a filial correta da SE1 (compartilhada ou exclusiva) "
cSQL += Chr(10) + "        	pr_INT_XFILIAL(	v_cEmpresa, 'SE1', p_cE1_FILIAL, v_cE1_FILIAL);"
cSQL += Chr(10)      
cSQL += Chr(10) + "        --Verifica se existe as tabelas de Descontos condicionas na base do Protheus"
cSQL += Chr(10) + "        v_cQuery := 'SELECT COUNT(*) FROM ALL_TAB_COLUMNS WHERE TABLE_NAME LIKE ''FRH%''';"
cSQL += Chr(10) + "        EXECUTE IMMEDIATE v_cQuery INTO v_nExistFRH;"
cSQL += Chr(10)  
cSQL += Chr(10) + "        --Verifica se possui os campos de desconto condicional na SE1"
cSQL += Chr(10) + "        v_cQuery := 'SELECT COUNT(*) FROM ALL_TAB_COLUMNS where COLUMN_NAME LIKE ''E1_DESCON1''';"
cSQL += Chr(10) + "        EXECUTE IMMEDIATE v_cQuery INTO v_nExistFld;"
cSQL += Chr(10) 
cSQL += Chr(10) + "        If (v_nExistFRH) > 0 and (v_nExistFld) > 0  then "
cSQL += Chr(10) + "            --Coleta o IdPerlet e o Plano de Pagamento associado ao titulo"
cSQL += Chr(10) + "            v_cQuery := 'SELECT  SCONTRATO.IDPERLET, SCONTRATO.CODPLANOPGTO ';"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || ' FROM ' ;"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || ' SPARCELA"+ PxCRetLink() +" , ' ;"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || ' SCONTRATO"+ PxCRetLink() +" ';"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || ' WHERE ';"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || ' SPARCELA.CODCOLIGADA = ' || cast(p_nColigada as varchar2);"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || ' AND SCONTRATO.CODCOLIGADA = ' || cast(p_nColigada as varchar2) ;"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || ' AND SPARCELA.IDPARCELA = ' || cast(p_cIDPARCELA as varchar2) ;"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || ' AND SCONTRATO.CODCONTRATO = SPARCELA.CODCONTRATO ';"
cSQL += Chr(10) + "            EXECUTE IMMEDIATE v_cQuery INTO v_nIdPerlet, v_cCodPlnPgt;"
cSQL += Chr(10) 
cSQL += Chr(10) + "            --Verifica se o Plano de Pagamento selecionado pois descontos condicionais cadastrados na FRH"
cSQL += Chr(10) + "            v_cQuery := 'SELECT COUNT(*) FROM FRH' || v_cEmpresa || '0';"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || ' WHERE ';"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || ' FRH_FILIAL = ''' || v_cE1_FILIAL || '''';"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || '  AND FRH_CODCOL = ''' || cast(p_nColigada as varchar2) || '''';"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || '  AND FRH_IDPERL = ''' || cast(v_nIdPerlet as varchar2) || '''';"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || '  AND FRH_PLNPGT = ''' || v_cCodPlnPgt || '''';"
cSQL += Chr(10) + "            v_cQuery := v_cQuery || '  AND D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "            EXECUTE IMMEDIATE v_cQuery INTO v_nExistPln;"
cSQL += Chr(10) 
cSQL += Chr(10) + "	   			--Verifica se existe a parcela selecionada no plano selecionado "
cSQL += Chr(10) + "				If (v_nExistPln) > 0 then "
cSQL += Chr(10) + "					--Coleta os valores de descontos e as datas limites na FRI "
cSQL += Chr(10) + "					v_cQuery := 'SELECT COUNT(*) '; "
cSQL += Chr(10) + "					v_cQuery := v_cQuery || ' FROM FRI' || v_cEmpresa || '0'; "
cSQL += Chr(10) + "					v_cQuery := v_cQuery || ' WHERE '; "
cSQL += Chr(10) + "					v_cQuery := v_cQuery || ' FRI_FILIAL = ''' || v_cE1_FILIAL || ''''; "
cSQL += Chr(10) + "					v_cQuery := v_cQuery || ' AND FRI_CODCOL = ''' || cast(p_nColigada as varchar2) || ''''; "
cSQL += Chr(10) + "					v_cQuery := v_cQuery || ' AND FRI_IDPERL = ''' || cast(v_nIdPerlet as varchar2) || ''''; "
cSQL += Chr(10) + "					v_cQuery := v_cQuery || ' AND FRI_PLNPGT = ''' || v_cCodPlnPgt || ''''; "
cSQL += Chr(10) + "					v_cQuery := v_cQuery || ' AND FRI_PARC = ''' || p_cE1_PARCELA || ''''; "
cSQL += Chr(10) + "					v_cQuery := v_cQuery || ' AND D_E_L_E_T_ = '' '''; "
cSQL += Chr(10) + "					EXECUTE IMMEDIATE v_cQuery INTO v_nExistParc; "
cSQL += Chr(10) + "				End If; "
cSQL += Chr(10)             
cSQL += Chr(10) + "            if (v_nIdPerlet) > 0 and (v_cCodPlnPgt) > 0 and (v_nExistPln) > 0 and (v_nExistParc) > 0 then"
cSQL += Chr(10) + "                --Coleta os valores de descontos e as datas limites na FRI"
cSQL += Chr(10) + "                v_cQuery := 'SELECT FRI_PERC1, FRI_PERC2, FRI_PERC3, FRI_DATE1, FRI_DATE2, FRI_DATE3 ';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' FROM FRI' || v_cEmpresa || '0';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' WHERE ';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' FRI_FILIAL = ''' || v_cE1_FILIAL || '''';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' AND FRI_CODCOL = ''' || cast(p_nColigada as varchar2) || '''';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' AND FRI_IDPERL = ''' || cast(v_nIdPerlet as varchar2) || '''';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' AND FRI_PLNPGT = ''' || v_cCodPlnPgt || '''';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' AND FRI_PARC = ''' || p_cE1_PARCELA || '''';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' AND D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "                EXECUTE IMMEDIATE v_cQuery INTO v_nE1_DESC1,v_nE1_DESC2,v_nE1_DESC3,v_cE1_DATAD1,v_cE1_DATAD2,v_cE1_DATAD3;"
cSQL += Chr(10) 
cSQL += Chr(10) + "                --Define valores vazios para as variaveis caso alguma esteja como null"
cSQL += Chr(10) + "                If (v_nE1_DESC1) = null then"
cSQL += Chr(10) + "                    v_nE1_DESC1 := 0;"
cSQL += Chr(10) + "                End If;"
cSQL += Chr(10) 
cSQL += Chr(10) + "                If (v_nE1_DESC2) = null then"
cSQL += Chr(10) + "                    v_nE1_DESC2 := 0;"
cSQL += Chr(10) + "                End If;"
cSQL += Chr(10) 
cSQL += Chr(10) + "                If (v_nE1_DESC3) = null then"
cSQL += Chr(10) + "                    v_nE1_DESC3 := 0;"
cSQL += Chr(10) + "                End If;"
cSQL += Chr(10)                 
cSQL += Chr(10) + "                If (v_cE1_DATAD1) = null then"
cSQL += Chr(10) + "                    v_cE1_DATAD1 := ' ';"
cSQL += Chr(10) + "                End If;"
cSQL += Chr(10) 
cSQL += Chr(10) + "                If (v_cE1_DATAD2) = null then"
cSQL += Chr(10) + "                   v_cE1_DATAD2 := ' ';"
cSQL += Chr(10) + "                End If;"
cSQL += Chr(10)                 
cSQL += Chr(10) + "                If (v_cE1_DATAD3) = null then"
cSQL += Chr(10) + "                   v_cE1_DATAD3 := ' ';"
cSQL += Chr(10) + "                End If;"
cSQL += Chr(10) 
cSQL += Chr(10) + "                --Faz o Update na SE1"
cSQL += Chr(10) + "                v_cQuery := 'UPDATE SE1' || v_cEmpresa || '0';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' SET E1_DESCON1 = ' || cast(v_nE1_DESC1 as varchar2) || ', ';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' E1_DESCON2 = ' || cast(v_nE1_DESC2 as varchar2) || ', ';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' E1_DESCON3 = ' || cast(v_nE1_DESC3 as varchar2) || ', ';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' E1_DTDESC1 = ''' || v_cE1_DATAD1 || ''',';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' E1_DTDESC2 = ''' || v_cE1_DATAD2 || ''',';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' E1_DTDESC3 = ''' || v_cE1_DATAD3 || '''';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' WHERE E1_FILIAL = ''' || v_cE1_FILIAL || '''';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' AND E1_PREFIXO = ''' || p_cE1_PREFIXO || '''';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' AND E1_NUM = ''' || p_cE1_NUM || '''';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' AND E1_PARCELA = ''' || p_cE1_PARCELA || '''';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' AND E1_TIPO = ''' || p_cE1_TIPO || '''';"
cSQL += Chr(10) + "                v_cQuery := v_cQuery || ' AND D_E_L_E_T_ = '' ''';"
cSQL += Chr(10) + "                EXECUTE IMMEDIATE v_cQuery;"
cSQL += Chr(10) 
cSQL += Chr(10) + "            End If;"
cSQL += Chr(10) + "        End if;"
cSQL += Chr(10) + "    End pr_CalcDescontoCond;"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografa a procedure³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := PxCCripOra(cSql) 
ClsSqlApply("PR_CALCDESCONTOCOND",cSQL,PROC)

return aRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCSPUnORA
Criação de Functions do tipo "comparilhada" (nao carrega empresa). Para Banco de Dados ORACLE   

@author  Denis D. Almeida
@version P10
@since 	 17/07/08
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCFnUnORA()      
Local cSQL 		:= ""
Local aRet 		:= {}
             
cSQL := "create or replace function padr "
cSQL += Chr(10) + " ( "
cSQL += Chr(10) + " 	v_campo varchar2, "
cSQL += Chr(10) + " 	v_value varchar2, "
cSQL += Chr(10) + " 	v_nformatnumeric varchar2 := 0, "
cSQL += Chr(10) + "    v_cTabela varchar2 "
cSQL += Chr(10) + " ) "
cSQL += Chr(10) + " return nvarchar2 "
cSQL += Chr(10) + " is "
cSQL += Chr(10) + " "  
cSQL += Chr(10) + " v_cmd	      varchar2(1000); "
cSQL += Chr(10) + " v_lengthnew	int; "
cSQL += Chr(10) + " v_lengthant	int; "
cSQL += Chr(10) + " v_name			varchar2(128); "
cSQL += Chr(10) + " v_retorno   varchar2(1000); "
cSQL += Chr(10) + " " 
cSQL += Chr(10) + " begin "
cSQL += Chr(10) + " " 
cSQL += Chr(10) + " v_lengthant := length(v_value);         "
cSQL += Chr(10) + "	if(ltrim(rtrim(upper(v_campo))) in ('D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_')) then "
cSQL += Chr(10) + "      select DISTINCT DATA_LENGTH, DATA_TYPE into v_lengthnew, v_name "
cSQL += Chr(10) + "        from ALL_TAB_COLUMNS  "
cSQL += Chr(10) + "       where COLUMN_NAME = ltrim(rtrim(upper(v_campo))) "
cSQL += Chr(10) + "         and DATA_TYPE in ('VARCHAR2', 'CHAR') "
cSQL += Chr(10) + "         and TABLE_NAME = ltrim(rtrim(upper(v_cTabela))); "
cSQL += Chr(10) + "   else "
cSQL += Chr(10) + "     select DATA_LENGTH, DATA_TYPE into v_lengthnew, v_name from ALL_TAB_COLUMNS where COLUMN_NAME =  ltrim(rtrim(upper(v_campo)))  and TABLE_NAME = ltrim(rtrim(upper(v_cTabela))) ; "
cSQL += Chr(10) + "   end if; "
cSQL += Chr(10) + " 	if ( lower(ltrim(rtrim(v_name))) ) in ('varchar2','char') then "
cSQL += Chr(10) + " 			v_retorno := RPAD(v_value,v_lengthnew,' '); "
cSQL += Chr(10) + " 	elsif ( lower(ltrim(rtrim(v_name))) ) in ('int','number') /*and ( v_nformatnumeric = 1 )*/ then "
cSQL += Chr(10) + "       v_retorno := LPAD(v_value,v_lengthnew,'0'); "
cSQL += Chr(10) + " 	else "
cSQL += Chr(10) + " 			v_retorno := v_value; "
cSQL += Chr(10) + " 	end if; "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " 	return v_retorno; "
cSQL += Chr(10) + " end padr; "
ClsSqlApply("PADR",cSQL,FUN)

return aRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCPkUnORA
Criação de "Packages" Para Banco de Dados ORACLE   

@author  Karen Honda
@version P10
@since 	 27/02/09
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCPkUnORA()      

local cSQL := ""

cSQL := "create or replace package INT_CLIENTE_pkg "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Karen Honda"
cSQL += Chr(10) + "-- Create date: 25/02/2009"
cSQL += Chr(10) + "-- Description:	Criação de package para a tabela INT_CLIENTE no oracle "
cSQL += Chr(10) + "--             	Devido problema de não permitir a atualização na propria tabela chamando pela trigger "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + " "
cSQL += Chr(10) + " as "
cSQL += Chr(10) + " type cli_rec is record "
cSQL += Chr(10) + " ( rid rowid  ); "
cSQL += Chr(10) + " "
cSQL += Chr(10) + " type cli_tbl is table of cli_rec index by binary_integer; "
cSQL += Chr(10) + " " 
cSQL += Chr(10) + " newRows cli_tbl; "
cSQL += Chr(10) + " empty cli_tbl; "
cSQL += Chr(10) + "end; "
ClsSqlApply("INT_CLIENTE_pkg",cSQL,FUN)

cSQL := "create or replace package INT_TITULO_pkg "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + "-- Author:		Karen Honda"
cSQL += Chr(10) + "-- Create date: 25/02/2009"
cSQL += Chr(10) + "-- Description:	Criação de package para a tabela INT_TITULO no oracle "
cSQL += Chr(10) + "--             	Devido problema de não permitir a atualização na propria tabela chamando pela trigger "
cSQL += Chr(10) + "-- ============================================="
cSQL += Chr(10) + " "
cSQL += Chr(10) + " as " 
cSQL += Chr(10) + " type tit_rec is record "
cSQL += Chr(10) + " ( rid rowid  ); "
cSQL += Chr(10) + " type tit_tbl is table of tit_rec index by binary_integer; "
cSQL += Chr(10) + " " 
cSQL += Chr(10) + " newRows tit_tbl; "
cSQL += Chr(10) + " empty tit_tbl; "
cSQL += Chr(10) + "end; "
ClsSqlApply("INT_TITULO_pkg",cSQL,FUN)

return                  

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCAtuBase
Efetua a carga inicial na tabela SA6 (BANCOS) do campo novo do Protheus.
Esta rotina tambem realiza o registro dos novos motivos de baixa no arquivo SIGAADV.MOT   

@author  Karen Honda, Cesar Bianchi
@version P10
@since 	 17/11/08
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCAtuBase()
Local cAlias1 	:= GetNextAlias()
Local cQRY 		:= ""
Local cNextItem := ""
Local aCmpMotBx := {} 				//Array com os campos da tbl temporaria de motivos de baixa.
Local cArqTmp 	:= ""              	//Caminho "path" do arquivo temporario na estrutura system
Local cIndTRB	:= ""				//Caminho "path" do arquivo de indices da area temporaria	
Local cFile 	:= "SIGAADV.MOT"  	//Arquivo que contem os cadastros de motivos de baixa. Padrao Protheus.
Local nHdlMot   := 0				//Handle de criacao do arquivo SIGAADV.MOT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a carga inicial na tabela SA6 (BANCOS) do campo novo do Protheus       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQRY := " SELECT MAX(SA6.A6_CODCXA) CODCXA FROM " + RetSQLName("SA6") + " SA6 "
cQRY += " WHERE SA6.D_E_L_E_T_ = ' ' "

dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQRY),cAlias1,.F.,.T.)
If (cAlias1)->( !Eof() )
	cNextItem := StrZero( val( (cAlias1)->CODCXA ), TAMSX3("A6_CODCXA")[1] )	

Else
	cNextItem := StrZero( 0, TAMSX3("A6_CODCXA")[1] )		
EndIf
(cAlias1)->( DBCloseArea() )

cQRY := " SELECT SA6.R_E_C_N_O_ RECNO FROM " + RetSQLName("SA6") + " SA6 "
cQRY += " WHERE SA6.A6_CODCXA = ' ' AND SA6.D_E_L_E_T_ = ' ' "

dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQRY),cAlias1,.F.,.T.)   
dbSelectArea("SA6") 
	
While (cAlias1)->( !EoF() )
	cNextItem := StrZero( val( cNextItem ) + 1, TAMSX3("A6_CODCXA")[1] ) 
	SA6->( DBGoTo( (cAlias1)->RECNO ) )
	Reclock("SA6", .F.)
	SA6->A6_CODCXA := cNextItem 		
	SA6->( MsUnlock() )
	(cAlias1)->( DBSkip() )	
EndDo
(cAlias1)->( DBCloseArea() )                                               

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a criacao do motivo de baixa "CANCELAMENTO CLASSIS" no SIGAADV.MOT³
//³Para tal operacao, eh necessario 'apendar' o conteudo de SIGAADV.MOT para³
//³uma area temporaria e nesta area realizar as edicoes necessarias. Ao ter-³
//³mino, deve-se 'importar' o conteudo da area temporaria para o SIGAADV.MOT³
//³SIGA3286.																³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a area temporaria MOTBXA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCmpMotBx:={	{"SIGLA"    , 	"C" 	, 03,0},;
				{"DESCR"    , 	"C" 	, 10,0},;
				{"CARTEIRA" , 	"C" 	, 01,0},;
				{"MOVBANC"	,	"C"		, 01,0},;
				{"COMIS"	,	"C"		, 01,0},;
				{"CHEQUE"	,	"C"		, 01,0} }	
cArqTmp := CriaTrab( aCmpMotBx , .T.)
dbUseArea( .T.,, cArqTmp, "MOTBXA", .T., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o indice  do arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Iif(File(cIndTRB + OrdBagExt())  ,FErase(cIndTRB + OrdBagExt()     ) ,Nil)   
cIndTRB := CriaTrab(Nil, .F.)
IndRegua("MOTBXA",cIndTRB,"SIGLA + DESCR ",,,'...')
dbClearIndex()
dbSetIndex(cIndTRB + OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o arquivo SIGAADV.MOT nao exista, cria um em branco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !FILE(cFile)
	nHdlMot := MSFCreate(cFile,0)
	IF nHdlMot == -1
		HELP(" ",1,"MOT_ERROR")
		Final("Erro F_"+str(ferror(),2)+" em SIGAADV.MOT")
	Endif
	if __Language == "ENGLISH"
		fWrite(nHdlMot,"NORNORMAL    ASSS"+chr(13)+chr(10))
		fWrite(nHdlMot,"DACEXCHANGE  ANNN"+chr(13)+chr(10))
		fWrite(nHdlMot,"DEVDEVOLUTIONANNN"+chr(13)+chr(10))
		fWrite(nHdlMot,"DEBDEBIT CC  PSNN"+chr(13)+chr(10))
		fWrite(nHdlMot,"VENVENDOR    PNNN"+chr(13)+chr(10))
	elseif __Language == "SPANISH"
		fWrite(nHdlMot,"NORNORMAL    ASSS"+chr(13)+chr(10))
		fWrite(nHdlMot,"DACPERMUTA   ANNN"+chr(13)+chr(10))
		fWrite(nHdlMot,"DEVDEVOLUCIONANNN"+chr(13)+chr(10))
		fWrite(nHdlMot,"DEBDEBITO CC PSNN"+chr(13)+chr(10))
		fWrite(nHdlMot,"VENTIT.BANCO PNNN"+chr(13)+chr(10))
	else	
	    fWrite(nHdlMot,"NORNORMAL    ASSS"+chr(13)+chr(10))
	    fWrite(nHdlMot,"DACDACAO     ANNN"+chr(13)+chr(10))
	    fWrite(nHdlMot,"DEVDEVOLUCAO ANNN"+chr(13)+chr(10))
	    fWrite(nHdlMot,"DEBDEBITO CC PSNN"+chr(13)+chr(10))
	    fWrite(nHdlMot,"VENVENDOR    PNNN"+chr(13)+chr(10))
	endif    
	fClose(nHdlMot)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apenda o conteudo de SIGAADV.MOT na area temporaria MOTBXA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("MOTBXA")
MOTBXA->(dbSetOrder(1))
dbSelectArea("MOTBXA")
APPEND FROM &cFile SDF
MOTBXA->(dbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o motivo "Cancelamento Classis" ja existe.		   ³
//³Em caso positivo, exclui o mesmo para sua criacao posteriormente³
//³Manter desta forma, para que seja possivel realizar manutencoes ³
//³futuramente apenas executando esta rotina novamente			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if MOTBXA->(dbSeek('CCLC. CLASSIS'))
	RecLock('MOTBXA',.F.)
	MOTBXA->(dbDelete())
	MOTBXA->(msUnlock())
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registra o motivo de baixa Cancelamento Classis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock('MOTBXA',.T.)
MOTBXA->SIGLA    := 'CCL'
MOTBXA->DESCR    := 'C. CLASSIS'
MOTBXA->CARTEIRA := 'A'
MOTBXA->MOVBANC  := 'N'
MOTBXA->COMIS    := 'N'
MOTBXA->CHEQUE   := 'N'
MOTBXA->(msUnlock())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Importa a area temporaria MOTBXA para o arquivo SIGAADV.MOT e Fecha area³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("MOTBXA")
FERASE(cFile)
Copy to &cFile SDF
MOTBXA->(dbCloseArea())
iif(File(cArqTmp+GetDBExtension()),FErase(cArqTmp+GetDBExtension() ) ,Nil)
iif(File(cIndTRB + OrdBagExt())  ,FErase(cIndTRB + OrdBagExt()     ) ,Nil)   
	
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCAtuSx5
Funcao para atualizacao/inclusao de registro na tabela SX5.

@author  Alberto Deviciente
@version P10
@since 	 12/01/09
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCAtuSx5()
Local cQuery 	:= ""
Local aDados 	:= {}
Local nInd 		:= 0

//			Chave  Descricao
aAdd(aDados, {"B", "ABONO"					,"INDEMNIZACIÓN"					,"ALLOWANCE"			} )
aAdd(aDados, {"D", "DEVOLUCAO DE FALTA"		,"DEVOLUCIÓN DE LA PIEL"			,"RETURN OF MISSING" 	} )
aAdd(aDados, {"J", "FALTA JUSTIFICADA"		,"FALTA EVIDENCIA"					,"EVIDENCE MISSING"		} )
aAdd(aDados, {"F", "FALTA NAO JUSTIFICADA"	,"LAS AUSENCIAS NO JUSTIFICADAS"	,"UNEXCUSED ABSENCES" 	} )
aAdd(aDados, {"A", "ATRASO"					,"RETRASO"							,"DELAY"				} )

dbSelectArea("SX5")

For nInd := 1 to len(aDados)
	cQuery := "select count(*) QTD "
	cQuery += "  from "+RetSQLName("SX5")
	cQuery += " where X5_FILIAL  = '  '"
	cQuery += "   and X5_TABELA  = 'GB'"
	cQuery += "   and X5_CHAVE  = '"+aDados[nInd][1]+"'"
	cQuery += "   and D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYSX5", .F., .F. )
	
	if QRYSX5->QTD == 0
		RecLock("SX5",.T.)
		SX5->X5_FILIAL 	:= "  "
		SX5->X5_TABELA	:= "GB"
		SX5->X5_CHAVE	:= aDados[nInd][1]
		SX5->X5_DESCRI	:= aDados[nInd][2]
		SX5->X5_DESCSPA	:= aDados[nInd][3]
		SX5->X5_DESCENG	:= aDados[nInd][4]
		SX5->( MsUnLock() )
	endif
	
	QRYSX5->( dbCloseArea() )
	
Next nInd

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCDropEx
Chama a rotina generica responsavel por dropa tabelas, procedures, functions 
e trigers que NAO sao utilizadas pela integracao Protheus x Classis. Estes 
itens foram criados ocasionalmente p/ testes ou durante a implantacao do sistema
nos clientes-pilotos. UTILIZADO PARA CADA EMPRESA PRESENTE NO SIGAMAT.EMP	

@param  cEmp - Codigo da empresa em execucao
@author  Cesar A. Bianchi
@param	 cField - Nome do campo pesquisado
@version P10
@since 	 190/08/09
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCDropEx(cEmp)
Local nI := 1
Local aItens  := {}

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³     PARA EXCLUIR TRIGGERS/FUNCTIONS/PROCEDURES EXCLUSIVAS NAO MAIS UTILIZADAS, BASTA APENAS ADICIONA-LOS NESTE ARRAY     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//aItens[nX,1]	- Nome do Item
//aItens[nX,2]	- Tipo do item (PR = Procedure, TR = Trigger, FN = Function, TB = Table
aAdd(aItens,{"existsSRO"+alltrim(cEmp)					,"FN"	})
aAdd(aItens,{"AcInfProfess"+alltrim(cEmp) 				,"PR"	})
aAdd(aItens,{"pr_executeTitulacao"+alltrim(cEmp)		,"PR"	})
aAdd(aItens,{"pr_crItemInterface"+alltrim(cEmp)			,"PR"	})
aAdd(aItens,{"pr_IncludeAlterSRO_SRC"+alltrim(cEmp)		,"PR"	})
aAdd(aItens,{"pr_process_INT_SRO"+alltrim(cEmp)			,"PR"	})
aAdd(aItens,{"pr_aTarefas"+alltrim(cEmp)				,"PR"	})
aAdd(aItens,{"TR_StartSincronizacao"+alltrim(cEmp)		,"TR"	})

For nI := 1 to len(aItens)
	PxCDropObj(aItens[nI,1],aItens[nI,2])
Next nI			

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCDropUn
Dropa tabelas, procedures, functions e trigers que NAO sao utilizadas pela integracao 
Protheus x Classis. Estes itens foram criados ocasionalmente p/ testes ou durante a 
implantacao do sistema clientes-pilotos. UTILIZADO P/ PROCEDURES/TRIGERS UNICAS 
(COMPARTILHADAS EMP) 

@author  Cesar A. Bianchi
@param	 cField - Nome do campo pesquisado
@version P10
@since 	 190/08/09
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCDropUn()
Local nI := 1
Local aItens  := {}

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³   PARA EXCLUIR TRIGGERS/FUNCTIONS/PROCEDURES COMPARTILHADAS NAO MAIS UTILIZADAS, BASTA APENAS ADICIONA-LOS NESTE ARRAY   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//aItens[nX,1]	- Nome do Item
//aItens[nX,2]	- Tipo do item (PR = Procedure, TR = Trigger, FN = Function, TB = Table
aAdd(aItens,{"pr_Funcionario"				,"PR"	})
aAdd(aItens,{"pr_ListTriggersBD"			,"PR"	})
aAdd(aItens,{"pr_MailIntegracao"			,"PR"	})
aAdd(aItens,{"EnviaEmail"					,"PR"	})
aAdd(aItens,{"pr_SincStatusMail"			,"PR"	})
aAdd(aItens,{"pr_SincronizBaseIntgr"		,"PR"	})
aAdd(aItens,{"pr_MailFinalSincronizacao"	,"PR"	})
aAdd(aItens,{"p_sendmail"					,"PR"	})
aAdd(aItens,{"INT_PARAMRH"					,"TB"	})
aAdd(aItens,{"INT_FUNCAOLOG"				,"TB"	})
aAdd(aItens,{"TBLSRXTMP"					,"TB"	})
aAdd(aItens,{"INT_LOGINTERFACE"				,"TB"	})
aAdd(aItens,{"INT_CONFMAIL"					,"TB"	})
aAdd(aItens,{"INT_DEPARA"					,"TB"	})
aAdd(aItens,{"INT_ESTADOLOG"				,"TB"	})
aAdd(aItens,{"CONFSINCRONIZ"				,"TB"	})
aAdd(aItens,{"INSINCRONIZA"					,"TB"	})
aAdd(aItens,{"pr_SchedulerMailOrcl"			,"PR"	})
aAdd(aItens,{"pr_ContasReceber_MAN"			,"PR"	})
aAdd(aItens,{"pr_ContasReceber_INT"			,"PR"	})
aAdd(aItens,{"pr_MoedasContabeis"			,"PR"	})
aAdd(aItens,{"pr_CentroCusto"		   		,"PR"	})
aAdd(aItens,{"pr_ContaCaixa"		   		,"PR"	})
aAdd(aItens,{"pr_geraOBStbl"		   		,"PR"	})

For nI := 1 to len(aItens)
	PxCDropObj(aItens[nI,1],aItens[nI,2])
Next nI

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCFilSx6
Retorna um array com todas as filiais presentes no sigamat conforme a empressa passada 
como parametro, sendo a primeira posicao sempre VAZIO tamanho 2

@author  Alberto Deviciente
@version P10
@since 	 12/01/09
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCFilSx6(cEmp)
Local aRet		:= {}
Local aSM0Area 	:= SM0->(getArea())
Local aArea		:= getArea()
Default cEmp 	:= ""

aADD(aRet,"  ")
dbSelectArea("SM0")
SM0->(dbSetOrder(1))
if SM0->(dbSeek(cEmp))
	While alltrim(SM0->M0_CODIGO) == alltrim(cEmp)
		aADD(aRet,alltrim(SM0->M0_CODFIL))
		SM0->(dbSkip())	
	EndDo
endif

RestArea(aSM0Area)
RestArea(aArea)
Return aRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCDesCon
Cria novas tabelas que nao sao intermediarias e estao presentes no dicionario de dados
do Microsiga Protheus.

@author  Cesar A. Bianchi
@version P10
@since 	 02/08/10
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCDesCon()
Local cUsadoKey		:= ""
Local cReservKey	:= ""
Local cUsadoObr		:= ""
Local cReservObr	:= ""
Local cUsadoOpc		:= ""
Local cReservOpc	:= ""
Local cUsadoNao		:= ""
Local cReservNao	:= ""
Local nI			:= 0
Local nJ			:= 0	
Local aGravaSX		:= {}  
Local aAlias		:= {'FRH','FRI'}
Local aEstrut	:= {"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
					"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
					"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
					"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" , "X3_PYME"   }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem os tipos Obrigatorio SIM/NAO/CHAVE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
If SX3->( dbSeek("JA2_NUMRA ") ) //Este campo eh chave
	cUsadoKey	:= SX3->X3_USADO
	cReservKey	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("JA2_NOME  ") ) //Este campo eh obrigatorio e permite alterar
	cUsadoObr	:= SX3->X3_USADO
	cReservObr	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("JA2_CODFAM") ) //Este campo eh opcional e permite alterar
	cUsadoOpc	:= SX3->X3_USADO
	cReservOpc	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("JA2_FILIAL") ) //Este campo nao eh usado
	cUsadoNao	:= SX3->X3_USADO
	cReservNao	:= SX3->X3_RESERV
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a tabela FRH no SX2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SX2')
SX2->(dbSetOrder(1))
if SX2->(!dbSeek('FRH'))
	RecLock('SX2',.T.)
	SX2->X2_CHAVE   := 'FRH'
	SX2->X2_PATH    := ''
	SX2->X2_ARQUIVO := 'FRH'+SM0->M0_CODIGO+'0'
	SX2->X2_NOME    := STR0004 //"Header desconto condicional"
	SX2->X2_NOMESPA := STR0004 //"Header desconto condicional"
	SX2->X2_NOMEENG := STR0004 //"Header desconto condicional"
	SX2->X2_MODO    := 'E'
	SX2->X2_DELET   := 0
	SX2->X2_TTS     := ''
	SX2->X2_UNICO   := 'FRH_FILIAL+FRH_CODCOL+FRH_IDPERL+FRH_PLNPGT'
	SX2->X2_PYME    := 'S'
	SX2->(msUnlock())  
Endif 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria os campos da FRH no SX3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
aGravaSx := {}
If SX3->(!dbSeek('FRH_FILIAL'))
	aAdd(aGravaSX,{ 'FRH'			   		,'01'      				,'FRH_FILIAL'          ,;               //Arquivo,  //Ordem,         //Campo,
					'C'     		   		,2         				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0005           		,STR0005				,STR0005               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0005					,STR0005				,STR0005			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@!'			   		,''		  				,cUsadoNao             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRH_PLNPGT'))
	aAdd(aGravaSX,{ 'FRH'			   		,'02'      				,'FRH_PLNPGT'          ,;               //Arquivo,  //Ordem,         //Campo,
					'C'     		   		,10        				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0008           		,STR0008				,STR0008               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0008					,STR0008				,STR0008			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@!'			   		,''		  				,cUsadoKey             ,;				//Picture   //Valid          //USADO
					''				   		,'FRH_RM'  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservKey		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'S'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRH_CODCOL'))
	aAdd(aGravaSX,{ 'FRH'			   		,'03'      				,'FRH_CODCOL'          ,;               //Arquivo,  //Ordem,         //Campo,
					'C'     		   		,8         				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0006           		,STR0006				,STR0006               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0006					,STR0006				,STR0006			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@!'			   		,''		  				,cUsadoNao             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservKey		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRH_IDPERL'))
	aAdd(aGravaSX,{ 'FRH'			   		,'04'      				,'FRH_IDPERL'          ,;               //Arquivo,  //Ordem,         //Campo,
					'C'     		   		,4         				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0007           		,STR0007				,STR0007               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0007					,STR0007				,STR0007			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@!'			   		,''		  				,cUsadoKey             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservKey		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'S'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRH_DESCRI'))
	aAdd(aGravaSX,{ 'FRH'			   		,'05'      				,'FRH_DESCRI'          ,;               //Arquivo,  //Ordem,         //Campo,
					'C'     		   		,60        				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0009           		,STR0009				,STR0009               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0009					,STR0009				,STR0009			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@!'			   		,''		  				,cUsadoOpc             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservOpc		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'S'		  			,'V'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'V'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,'Fn226GetD()'		   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRH_DTINI'))
	aAdd(aGravaSX,{ 'FRH'			   		,'06'      				,'FRH_DTINI'           ,;               //Arquivo,  //Ordem,         //Campo,
					'D'     		   		,8        				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0010           		,STR0010				,STR0010               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0010					,STR0010				,STR0010			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'  /  /    '			,''		  				,cUsadoOpc             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservOpc		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'V'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRH_DTFIM'))
	aAdd(aGravaSX,{ 'FRH'			   		,'07'      				,'FRH_DTFIM'           ,;               //Arquivo,  //Ordem,         //Campo,
					'D'     		   		,8        				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0011           		,STR0011				,STR0011               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0011					,STR0011				,STR0011			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'  /  /    '	   		,''		  				,cUsadoOpc             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservOpc		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'V'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava  cada campo existende no aGravaSx no SX3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
For nI:= 1 to len(aGravaSX)
	RecLock("SX3",.T.)
	For nJ:=1 To Len(aGravaSX[nI])
		If FieldPos(aEstrut[nJ])>0 .And. aGravaSX[nI,nJ] != NIL
			FieldPut(FieldPos(aEstrut[nJ]),aGravaSX[nI,nJ])
		EndIf
	Next nJ
	SX3->(msUnLock())	
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria os indices da FRH no SIX³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SIX')
SIX->(dbSetOrder(1))  
If SIX->(!dbSeek('FRH1'))
	RecLock('SIX',.T.)
	SIX->INDICE := 'FRH'
	SIX->ORDEM  := '1'
	SIX->CHAVE  := 'FRH_FILIAL+FRH_CODCOL+FRH_IDPERL+FRH_PLNPGT'
	SIX->DESCRICAO := STR0005 + " + " + STR0006 + " + " + STR0007 + " + " + STR0008 
	SIX->DESCSPA   := STR0005 + " + " + STR0006 + " + " + STR0007 + " + " + STR0008
	SIX->DESCENG   := STR0005 + " + " + STR0006 + " + " + STR0007 + " + " + STR0008
	SIX->PROPRI    := 'S'
	SIX->SHOWPESQ  := 'S'
	SIX->(msUnlock())
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a tabela FRI no SX2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SX2')
SX2->(dbSetOrder(1))
if SX2->(!dbSeek('FRI'))
	RecLock('SX2',.T.)
	SX2->X2_CHAVE   := 'FRI'
	SX2->X2_PATH    := ''
	SX2->X2_ARQUIVO := 'FRI'+SM0->M0_CODIGO+'0'
	SX2->X2_NOME    := STR0012 //"Itens desconto condicional"
	SX2->X2_NOMESPA := STR0012 //"Itens desconto condicional"
	SX2->X2_NOMEENG := STR0012 //"Itens desconto condicional"
	SX2->X2_MODO    := 'E'
	SX2->X2_DELET   := 0
	SX2->X2_TTS     := ''
	SX2->X2_UNICO   := 'FRI_FILIAL+FRI_CODCOL+FRI_IDPERL+FRI_PLNPGT+FRI_PARC'
	SX2->X2_PYME    := 'S'
	SX2->(msUnlock())  
Endif 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria os campos da FRI no SX3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
aGravaSx := {}
If SX3->(!dbSeek('FRI_FILIAL'))
	aAdd(aGravaSX,{ 'FRI'			   		,'01'      				,'FRI_FILIAL'          ,;               //Arquivo,  //Ordem,         //Campo,
					'C'     		   		,2         				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0005           		,STR0005				,STR0005               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0005					,STR0005				,STR0005			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@!'			   		,''		  				,cUsadoNao             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf 

If SX3->(!dbSeek('FRI_CODCOL'))
	aAdd(aGravaSX,{ 'FRI'			   		,'02'      				,'FRI_CODCOL'          ,;               //Arquivo,  //Ordem,         //Campo,
					'C'     		   		,8         				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0006           		,STR0006				,STR0006               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0006					,STR0006				,STR0006			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@!'			   		,''		  				,cUsadoNao             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservKey		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRI_IDPERL'))
	aAdd(aGravaSX,{ 'FRI'			   		,'03'      				,'FRI_IDPERL'          ,;               //Arquivo,  //Ordem,         //Campo,
					'C'     		   		,4         				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0007           		,STR0007				,STR0007               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0007					,STR0007				,STR0007			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@!'			   		,''		  				,cUsadoNao             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservKey		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRI_PLNPGT'))
	aAdd(aGravaSX,{ 'FRI'			   		,'04'      				,'FRI_PLNPGT'          ,;               //Arquivo,  //Ordem,         //Campo,
					'C'     		   		,10        				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0008           		,STR0008				,STR0008               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0008					,STR0008				,STR0008			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@!'			   		,''		  				,cUsadoNao             ,;				//Picture   //Valid          //USADO
					''				   		,''						,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservKey		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRI_PARC'))
	aAdd(aGravaSX,{ 'FRI'			   		,'05'      				,'FRI_PARC' 	       ,;               //Arquivo,  //Ordem,         //Campo,
					'C'     		   		,2        				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0013           		,STR0013				,STR0013               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0013					,STR0013				,STR0013			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@E 99'			   		,''		  				,cUsadoKey             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservKey		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRI_VALOR'))
	aAdd(aGravaSX,{ 'FRI'			   		,'06'      				,'FRI_VALOR'           ,;               //Arquivo,  //Ordem,         //Campo,
					'N'     		   		,17        				,2                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0014           		,STR0014				,STR0014               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0014					,STR0014				,STR0014			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@E 999,999,999,999.99' ,''		  				,cUsadoOpc             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRI_VENORI'))
	aAdd(aGravaSX,{ 'FRI'			   		,'07'      				,'FRI_VENORI'          ,;               //Arquivo,  //Ordem,         //Campo,
					'D'     		   		,8        				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0015           		,STR0015				,STR0015               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0015					,STR0015				,STR0015			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'  /  /    '			,''		  				,cUsadoOpc             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRI_PERC1'))
	aAdd(aGravaSX,{ 'FRI'			   		,'08'      				,'FRI_PERC1'          ,;                //Arquivo,  //Ordem,         //Campo,
					'N'     		   		,6        				,2                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0016           		,STR0016				,STR0016               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0016					,STR0016				,STR0016			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@E 999.99' 			,''		  				,cUsadoOpc             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRI_DATE1'))
	aAdd(aGravaSX,{ 'FRI'			   		,'09'      				,'FRI_DATE1'          ,;                //Arquivo,  //Ordem,         //Campo,
					'D'     		   		,8        				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0017           		,STR0017				,STR0017               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0017					,STR0017				,STR0017			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'  /  /    ' 			,''		  				,cUsadoOpc             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf 

If SX3->(!dbSeek('FRI_PERC2'))
	aAdd(aGravaSX,{ 'FRI'			   		,'10'      				,'FRI_PERC2'          ,;                //Arquivo,  //Ordem,         //Campo,
					'N'     		   		,6        				,2                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0018           		,STR0018				,STR0018               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0018					,STR0018				,STR0018			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@E 999.99' 			,''		  				,cUsadoOpc             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRI_DATE2'))
	aAdd(aGravaSX,{ 'FRI'			   		,'11'      				,'FRI_DATE2'          ,;                //Arquivo,  //Ordem,         //Campo,
					'D'     		   		,8        				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0019           		,STR0019				,STR0019               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0019					,STR0019				,STR0019			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'  /  /    ' 			,''		  				,cUsadoOpc             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRI_PERC3'))
	aAdd(aGravaSX,{ 'FRI'			   		,'12'      				,'FRI_PERC3'          ,;               //Arquivo,  //Ordem,         //Campo,
					'N'     		   		,6        				,2                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0020           		,STR0020				,STR0020               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0020					,STR0020				,STR0020			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'@E 999.99' 			,''		  				,cUsadoOpc             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

If SX3->(!dbSeek('FRI_DATE3'))
	aAdd(aGravaSX,{ 'FRI'			   		,'13'      				,'FRI_DATE3'          ,;               //Arquivo,  //Ordem,         //Campo,
					'D'     		   		,8        				,0                     ,;               //Tipo,     //Tamanho,       //Decimal
					STR0021           		,STR0021				,STR0021               ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
					STR0021					,STR0021				,STR0021			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
					'  /  /    ' 			,''		  				,cUsadoOpc             ,;				//Picture   //Valid          //USADO
					''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
					cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
					''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
					'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
					''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
					''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW
					''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava  cada campo existende no aGravaSx no SX3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
For nI:= 1 to len(aGravaSX)
	RecLock("SX3",.T.)
	For nJ:=1 To Len(aGravaSX[nI])
		If FieldPos(aEstrut[nJ])>0 .And. aGravaSX[nI,nJ] != NIL
			FieldPut(FieldPos(aEstrut[nJ]),aGravaSX[nI,nJ])
		EndIf
	Next nJ
	SX3->(msUnLock())	
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria os indices da FRI no SIX³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SIX')
SIX->(dbSetOrder(1))  
If SIX->(!dbSeek('FRI1'))
	RecLock('SIX',.T.)
	SIX->INDICE := 'FRI'
	SIX->ORDEM  := '1'
	SIX->CHAVE  := 'FRI_FILIAL+FRI_CODCOL+FRI_IDPERL+FRI_PLNPGT+FRI_PARC'
	SIX->DESCRICAO := STR0005 + " + " + STR0006 + " + " + STR0007 + " + " + STR0008 + " + " + STR0013
	SIX->DESCSPA   := STR0005 + " + " + STR0006 + " + " + STR0007 + " + " + STR0008 + " + " + STR0013
	SIX->DESCENG   := STR0005 + " + " + STR0006 + " + " + STR0007 + " + " + STR0008 + " + " + STR0013
	SIX->PROPRI    := 'S'
	SIX->SHOWPESQ  := 'S'
	SIX->(msUnlock())
endif
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para cada alias presente no array aAlias, executa a sincronizacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to len(aAlias)
	//Fecha a area caso esteja aberta
	if Select(aAlias[nI])>0
	    (aAlias[nI])->(dbCloseArea())
	endif
	
	//Atualiza o banco de dados
	X31UpdTable(aAlias[nI])
	TcRefresh(aAlias[nI])
	dbSelectArea(aAlias[nI])
	(aAlias[nI])->(dbSetOrder(1))
	(aAlias[nI])->(dbCloseArea())
	dbSelectArea(aAlias[nI])
Next nI

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCCripOra
Retorna uma procedure ORACLE criptografada conforme a procedure recebida como parametro

@author  Cesar A. Bianchi
@version P10
@since 	 25/08/10
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCCripOra(cSqlOri)
Local cSqlRet 	:= ""
Local nHndl1	:= 0
Local nHndl2	:= 0
Local cAlfab 	:= "ABCDEFGHIJKLMNOPQRSTUVXZWY1234567890abcdefghijklmnopqrstuvxzwy1234567890"
Local cFileOri	:= ""
Local cFileDes	:= ""
Local cFileBat	:= ""
Local nI		:= 1
Local cTxtBat	:= ""
Default cSqlOri := ""

//If lOracle .and. !Empty(cSqlOri) .and. !ClsIsDev() .and. !Empty(cPathWrap)
If .F. //Comentado TEMPORARIAMENTE POR MOTIVO DE STRING SIZE OVERFLOW - CESAR A. BIANCHI EM 21/01/2011
	CursorWait()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define os nomes dos arquivos de origem e destino e de bat (Random)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    For nI := 1 to 16
    	cFileOri += substr(cAlfab,Randomize(1,73),1)
    	cFileDes += substr(cAlfab,Randomize(1,73),1)
    	cFileBat += substr(cAlfab,Randomize(1,73),1)
    Next nI
    cFileOri += ".sql"
    cFileDes += ".sql"    
    cFileBat += ".bat"
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o arquivo temporario de origem e grava a query recebida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHndl1 := FCreate(cPathWrap + cFileOri,FC_NORMAL) 
	FWrite(nHndl1,cSqlOri)
    FClose(nHndl1)
   	Sleep(500)
   	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o arquivo bat que executara o wrap.exe com a query recebida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTxtBat := cPathWrap + "wrap.exe iname="+cPathWrap+cFileOri + " oname="+cPathWrap+cFileDes
	nHndl2 := FCreate(cPathWrap + cFileBat,FC_NORMAL)
	FWrite(nHndl2,cTxtBat)
	FClose(nHndl2)
	Sleep(300)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa o arquivo bat³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	ShellExecute("Open",cPathWrap+cFileBat,"","C:\",0)
    Sleep(500) //Nao alterar este valor de sleeping - SIGA3286
   	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Abre o arquivo de destino e grava na variavel de retorno da funcao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FT_FUse(cPathWrap+cFileDes) 		
	FT_FGoTop()
	While !FT_FEof()
		cSqlRet	+= FT_FReadLn() + chr(10)
		FT_FSkip()
	EndDo
	cSqlRet	+= chr(10)
    FT_Fuse()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Por fim, apaga todos os arquivos .sql criados e devolve a query cirptografada³
	//³Sempre excluir neste momento, para evitar que o usuario consiga acessar os ar³
	//³quivos derrubando o server do Protheus - SIGA3286							³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If File(cPathWrap+cFileBat)
    	FErase(cPathWrap+cFileBat)
    EndIf
    
    If File(cPathWrap+cFileOri)
    	FErase(cPathWrap+cFileOri)
    EndIf

    If File(cPathWrap+cFileDes)
    	FErase(cPathWrap+cFileDes)
    EndIf
    
    CursorArrow()
Else
	cSqlRet := cSqlOri
EndIf

Return cSqlRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} UpF12PrepW
Prepara o ambiente Oracle, copiando o executavel WRAP.EXE presente no Oracle-Server
para a uma pasta temporaria o aplicativo WRAP.EXE eh necessario para criptografar as 
procedures/Triggers e Functions Oracle da integracao.

@author  Cesar A. Bianchi
@version P10
@since 	 25/08/10
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function UpF12PrepW()
Local cPathDest 	:= ""	//Caminho de destino da copia do WRAP.EXE
Local cOracleHome 	:= ""	//Caminho do ORACLE_HOME da estacao em execucao
Local aEnvironSO	:= {}	//Array com os itens da variavel PATH do sistema operacional	
Local cAux			:= ""	//Variavel auxiliar para apoio
Local nI			:= 0	//Contador do Laco For/Next
Local cAlfab		:= ""	//String com letras do alfabeto
Local nHndl1        := 0	//Handle de controle do arquivo bat
Local cBuffer  		:= ""	//Variavel auxiliar, para gravacao das strings

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica qual o sistema operacional da estacao em uso³
//³Executa apenas se for Familia Microsoft Windows.		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetRemoteType() == 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define qual sera o caminho de destino dos arqvuivos criados 		³
	//³como o WRAP.EXE, o bat de leitura da variavel PATH e o arquivo	³
	//³texto com as variaveis gravadas. Possui um nome randomico.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPathDest := "C:\" 
	cAlfab := "ABCDEFGHIJKLMNOPQRSTUVXZWY1234567890abcdefghijklmnopqrstuvxzwy1234567890"
	For nI := 1 to 24
		cPathDest += substr(cAlfab,Randomize(1,73),1)
	Next nI
	MakeDir(cPathDest)
	cPathDest += "\" 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o arquivo tipo "bat" que le as variaveis de ambiente ³
	//³do sistema operacional e grava em um arquivo texto        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHndl1 := Fcreate(cPathDest+"load_system_environment.bat",FC_NORMAL)
	if nHndl1 == -1
		MsgInfo('Erro ao criar o arquivo bat.')
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Escreve os comandos do arquivo bat³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FSeek(nHndl1,0)
		FWrite(nHndl1,"SET PATH>" + cPathDest + "system_environments.txt")
		FClose(nHndl1)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa o arquivo bat³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       	ShellExecute("Open",cPathDest+"load_system_environment.bat","","C:\",0)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Eh necessario um delay para concluir a gravacao do arquivo txt³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       	Sleep(1000) 
	endif			
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta os conteudos da variavel PATH do sistema operacional³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FT_FUse(cPathDest + "system_environments.txt") 	//Abre o arquivo de texto
	FT_FGoTop() 									//Posiciona no inicio do arquivo
	While !FT_FEOF()								//Varre linha a linha do arquivo 
		cBuffer	:= FT_FReadLn()	
		
		If upper(substr(cBuffer,1,5)) == "PATH="  //Se a linha for referente a variavel PATH, entao separa a cada ponto e virgula e adicionando no array	
			//Separa os conteudos da variavel PATH em um array
			For nI := 6 to len(cBuffer)
				If substr(cBuffer,nI,1) != ";"
					cAux += substr(cBuffer,nI,1)
				Else
				    aAdd(aEnvironSO,cAux)
				    cAux := ""
				EndIf
			Next  nI
		EndIf
		FT_FSkip()
	EndDo
	FT_Fuse()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca pelo path $ORACLE_HOME$ dentro do array³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to len(aEnvironSO)
		If "ORACLE" $ upper(aEnvironSO[nI]) .or. ("PRODUCT" $ upper(aEnvironSO[nI]) .and. "BIN" $ upper(aEnvironSO[nI]))
			cOracleHome := aEnvironSO[nI]
			cOracleHome += iif(substr(cOracleHome,len(cOracleHome),1) != "\","\","" )
			exit
		EndIf
	Next nI
      	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o wrap.exe existe no ORACLE_HOME informado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cOracleHome) .and. File(cOracleHome+"wrap.exe")
        __CopyFile(cOracleHome+"wrap.exe",cPathDest+"wrap.exe")
	Else
		MsgInfo('O Servidor do Protheus-Server nao possui Oracle Server ou Client instalado ou o diretorio informado no ORACLE_HOME ('+ cOracleHome +') nao possui o arquivo wrap.exe')
	EndIf
EndIf

Return cPathDest

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCDelDir
Apaga todos os arquivos de um diretorio e em seguida apaga o diretorio. Funcao eh utilizada 
para apagar os arquivos de apoio do Oracle para Criptografia de Procedures.

@author  Cesar A. Bianchi
@version P10
@since 	 14/09/10
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCDelDir(cPathWrap)
Local aFiles := {}
Local nI	 := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga os arquivos do diretorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFiles := Directory(cPathWrap+"*.*")

For nI := 1 to len(aFiles)
	If File(cPathWrap+aFiles[nI,1])
		FErase(cPathWrap+aFiles[nI,1])
		Sleep(1500) //Eh necessario delay para concluir exclusao do arquivo
	EndIf
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga o diretorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DirRemove(cPathWrap)
	
Return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCDbLink
Retorna o nome do dbLink ou Linked Server + database, para uso dentro das "super-strings" 
de criacao de trigers e procedures. Caso nao exista dbLink no ambiente utilizado retorna
vazio para nao atralhar na sintaxe da procedure a ser criada.
 

@author  Cesar A. Bianchi
@version P10
@since 	 02/09/10
@return  cNome
/*/
//-------------------------------------------------------------------------------------
Function PxCRetLink()
Local cRet 		:= ""
Local cQuery	:= ""

If lMsSql
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta o nome do banco da RM³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT INT_ALIAS, INT_LINKSTATUS, INT_DBLINK FROM INT_ALIASBD WHERE INT_SISTEMA = 'RM' "
	iif(Select('TQR')>0,TQR->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"TQR", .F., .F. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se INT_LINKSTATUS eh 1, entao coleta o nome do link³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TQR->INT_LINKSTATUS == 1
		cRet := "[" + alltrim(INT_DBLINK)  + "]."
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta o nome do banco de dados do CorporeRm³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRet += "[" + alltrim(TQR->INT_ALIAS) + "]"
Else //ORACLE
	cQuery := "SELECT INT_ALIAS, INT_LINKSTATUS, INT_DBLINK FROM INT_ALIASBD WHERE INT_SISTEMA = 'RM' "
	iif(Select('TQR')>0,TQR->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"TQR", .F., .F. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se INT_LINKSTATUS eh 1, entao coleta o nome do link³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TQR->INT_LINKSTATUS == 1
    	cRet := alltrim(TQR->INT_DBLINK)
	EndIf
EndIf

TQR->(dbCloseArea())
Return cRet 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCDropObj
Dropa um objeto do banco de dados (Trigger, Procedure, Function ou Table)
Para dropar campos, utilize a funcao PxCNewCmp()
@param  cObject - Nome do objeto (sem preceder o nome de usuario owner)
		cType - Tipo do objeto (PR, TR, FN, TB)

@author  Cesar A. Bianchi
@param	 cField - Nome do campo pesquisado
@version P10
@since 	 04/02/2011
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function PxCDropObj(cObject,cType)
Local cQuery	:= ""
Local lMsSql  	:= "MSSQL"$Upper(TCGetDB())
Local aNames 	:= {}
Local cName		:= ""
Local nI		:= 0
Local cAlias	:= getNextAlias()
Default cObject := ""
Default cType 	:= ""

If !Empty(cObject) .and. !Empty(cType) .and. cType $ 'TR;PR;FN;TB'

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta o nome do objeto em Upper Case, Lower Case e Original Case   ³
	//³Pois alguns analistas e clientes compilaram estes objetos com estas ³
	//³variacoes no nome (tudo em maiusculo, tudo em minusculo, etc)       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aNames,alltrim(cObject))
    aAdd(aNames,alltrim(upper(cObject)))
    aAdd(aNames,alltrim(lower(cObject)))
	
	For nI := 1 to len(aNames)
		cName := aNames[nI]
		If lMsSql
			Do Case
				Case alltrim(upper(cType)) == "TR"
					//Dropa Trigger MsSql Server
					cQuery := "	if exists( select name from sysobjects where name = N'" + cName +"' and type = 'TR' ) "
					cQuery += Chr(10) + "	begin     "
					cQuery += Chr(10) + "		drop trigger dbo." + cName 
					cQuery += Chr(10) + "	end "
				Case alltrim(upper(cType)) == "PR"
					//Dropa Procedure MsSql Server
					cQuery := " if exists( select name from sysobjects where name = N'" + cName +"' and type = 'P' ) "
					cQuery += Chr(10) + " begin  "
					cQuery += Chr(10) + " 	drop procedure dbo." + cName
					cQuery += Chr(10) + " end "
				Case alltrim(upper(cType)) == "FN"
					//Dropa Function MsSql Server
					cQuery := " if exists( select * from dbo.sysobjects where id = object_id(N'[dbo].[" + cName + "]') and xtype in (N'FN', N'IF', N'TF') ) "
					cQuery += Chr(10) + " begin "
					cQuery += Chr(10) + " 	drop function dbo." + cName
					cQuery += Chr(10) + " end "
				Case alltrim(upper(cType)) == "TB"
					//Dropa tabela MsSql Server
					if TCCanOpen(cName)
						cQuery := " DROP TABLE dbo." + cName
					EndIf
			EndCase
		Else
			Do Case
				Case alltrim(upper(cType)) == "TR"
					//Dropa Trigger Oracle
					cQuery := "	SELECT COUNT(*) QTDE FROM ALL_PROCEDURES WHERE OBJECT_NAME =  '" + cName + "'"
					iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
					dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )
					If (cAlias)->QTDE > 0
						cQuery := "DROP TRIGGER " + cName
					EndIf
				Case alltrim(upper(cType)) == "PR"
					//Dropa Procedure Oracle
					cQuery := " SELECT COUNT(*) QTDE FROM ALL_PROCEDURES WHERE OBJECT_NAME =  '" + cName + "'"
					iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
					dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )
					If (cAlias)->QTDE > 0
						cQuery := "DROP PROCEDURE " + cName
					EndIf
				Case alltrim(upper(cType)) == "FN"
					//Dropa Funcrion Oracle
					cQuery := "	SELECT COUNT(*) QTDE FROM ALL_PROCEDURES WHERE OBJECT_NAME =  '" + cName + "'"
					iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
					dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )
					If (cAlias)->QTDE > 0
						cQuery := "DROP FUNCTION " + cName
					EndIf
				Case alltrim(upper(cType)) == "TB"
					//Dropa tabela Oracle
					if TCCanOpen(cName)
						cQuery := " DROP TABLE " + cName
					EndIf
			EndCase	
		EndIf
		//Executa no banco
		ClsSqlApply(cName,cQuery,DROP)		
	Next nI
EndIf

Return
