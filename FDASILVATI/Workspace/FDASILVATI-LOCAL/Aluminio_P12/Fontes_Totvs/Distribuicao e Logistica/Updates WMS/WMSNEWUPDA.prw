#INCLUDE "PROTHEUS.CH" 

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

User Function Sx3aWmsNew(aSx3)
//
// --- ATENÇÃO ---
// Coloque .F. na 2a. posição de cada elemento do array, para os dados do SX3
// que não serão atualizados quando o campo já existir.
//
//
// Campos Tabela D05
//
aAdd( aSX3, { ;
	{ 'D05', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D05_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal del sistema', .T. }, ; //X3_DESCSPA
	{ 'System Branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '' , .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D05', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D05_CODREC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod. Recurso', .T. }, ; //X3_TITULO
	{ 'Cod. Recurso', .T. }, ; //X3_TITSPA
	{ 'Resource Cd ', .T. }, ; //X3_TITENG
	{ 'Código do Recurso        ', .T. }, ; //X3_DESCRIC
	{ 'Codigo del recurso       ', .T. }, ; //X3_DESCSPA
	{ 'Resource Code            ', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistChav("D05",M->D05_CODREC)', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D05', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D05_DESREC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 40, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Rec. Fisico ', .T. }, ; //X3_TITULO
	{ 'Rec. Fisico ', .T. }, ; //X3_TITSPA
	{ 'Physical Res', .T. }, ; //X3_TITENG
	{ 'Descrição Recurso Fisico ', .T. }, ; //X3_DESCRIC
	{ 'Descripcion recurso fisic', .T. }, ; //X3_DESCSPA
	{ 'Physical Resource Descr  ', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistChav("D05",M->D05_CODREC)', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D05', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D05_CUSHR', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 9, .T. }, ; //X3_TAMANHO
	{ 2, .T. }, ; //X3_DECIMAL
	{ 'Custo Hora', .T. }, ; //X3_TITULO
	{ 'Costo hora', .T. }, ; //X3_TITSPA
	{ 'Hour Cost', .T. }, ; //X3_TITENG
	{ 'Custo Hora do Recurso', .T. }, ; //X3_DESCRIC
	{ 'Costo hora del recurso', .T. }, ; //X3_DESCSPA
	{ 'Resource Cost Hour', .T. }, ; //X3_DESCENG
	{ '@E 999,999.99', .T. }, ; //X3_PICTURE
	{ 'Positivo()', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D06
//
aAdd( aSX3, { ;
	{ 'D06', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D06_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal del sistema', .T. }, ; //X3_DESCSPA
	{ 'System Branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '' , .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D06', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D06_CODDIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód Distrib', .T. }, ; //X3_TITULO
	{ 'Cod Distrib', .T. }, ; //X3_TITSPA
	{ 'Distr Code', .T. }, ; //X3_TITENG
	{ 'Código da distribuição', .T. }, ; //X3_DESCRIC
	{ 'Codigo de distribucion', .T. }, ; //X3_DESCSPA
	{ 'Distribution Code', .T. }, ; //X3_DESCENG
	{ '999999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ 'GETSXENUM("D06","D06_CODDIS")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D06', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D06_TIPDIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tipo Distrib', .T. }, ; //X3_TITULO
	{ 'Tipo Distrib', .T. }, ; //X3_TITSPA
	{ 'Distr Status', .T. }, ; //X3_TITENG
	{ 'Tipo da distribuição', .T. }, ; //X3_DESCRIC
	{ 'Type de distribucion', .T. }, ; //X3_DESCSPA
	{ 'Distribution type', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"1"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Manual;2=Automatica', .T. }, ; //X3_CBOX
	{ '1=Manual;2=Automatica', .T. }, ; //X3_CBOXSPA
	{ '1=Manual;2=Automatic', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D06', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D06_SITDIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sit. Distrib', .T. }, ; //X3_TITULO
	{ 'Sit. Distrib', .T. }, ; //X3_TITSPA
	{ 'Distr Status', .T. }, ; //X3_TITENG
	{ 'Situação da distribuição', .T. }, ; //X3_DESCRIC
	{ 'Situacion de distribucion', .T. }, ; //X3_DESCSPA
	{ 'Distribution status', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("123")', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"1"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Aberta;2=Distribuida;3=Cancelada', .T. }, ; //X3_CBOX
	{ '1=Abierta;2=Distribuida;3=Anulada', .T. }, ; //X3_CBOXSPA
	{ '1=Open;2=Distributed;3=Canceled', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D06', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D06_DTGDIS', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt Ger Distr', .T. }, ; //X3_TITULO
	{ 'Fc Gen Distr', .T. }, ; //X3_TITSPA
	{ 'Destr Gen Dt', .T. }, ; //X3_TITENG
	{ 'Data geração distribuição', .T. }, ; //X3_DESCRIC
	{ 'Fecha generacion distribu', .T. }, ; //X3_DESCSPA
	{ 'Distr Generation Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D06', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D06_HRGDIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hr Ger Distr', .T. }, ; //X3_TITULO
	{ 'Hr Gen Distr', .T. }, ; //X3_TITSPA
	{ 'Iss Distr Tm', .T. }, ; //X3_TITENG
	{ 'Hora geração distribuição', .T. }, ; //X3_DESCRIC
	{ 'Hora generacion distribuc', .T. }, ; //X3_DESCSPA
	{ 'Distr generation time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D07
//
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D07_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal del sistema', .T. }, ; //X3_DESCSPA
	{ 'System branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D07_CODDIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod. Distrib', .T. }, ; //X3_TITULO
	{ 'Cod. Distrib', .T. }, ; //X3_TITSPA
	{ 'Distr Code', .T. }, ; //X3_TITENG
	{ 'Código da distribuição', .T. }, ; //X3_DESCRIC
	{ 'Codigo de distribucion', .T. }, ; //X3_DESCSPA
	{ 'Distribution code', .T. }, ; //X3_DESCENG
	{ '999999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D07_DOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Documento', .T. }, ; //X3_TITULO
	{ 'Documento', .T. }, ; //X3_TITSPA
	{ 'Document', .T. }, ; //X3_TITENG
	{ 'Número do doc. de entrada', .T. }, ; //X3_DESCRIC
	{ 'Numero de doc. de entrada', .T. }, ; //X3_DESCSPA
	{ 'Inflow doc number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '018', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D07_SDOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Série', .T. }, ; //X3_TITULO
	{ 'Serie', .T. }, ; //X3_TITSPA
	{ 'Series', .T. }, ; //X3_TITENG
	{ 'Série do doc. de entrada', .T. }, ; //X3_DESCRIC
	{ 'Serie del doc. de entrada', .T. }, ; //X3_DESCSPA
	{ 'Inflow Doc Series', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D07_FORNEC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Fornecedor', .T. }, ; //X3_TITULO
	{ 'Proveedor', .T. }, ; //X3_TITSPA
	{ 'Supplier', .T. }, ; //X3_TITENG
	{ 'Fornecedor', .T. }, ; //X3_DESCRIC
	{ 'Proveedor', .T. }, ; //X3_DESCSPA
	{ 'Supplier', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "ExistCPO('SA2')", .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SA2', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '001', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D07_LOJA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Loja', .T. }, ; //X3_TITULO
	{ 'Tienda', .T. }, ; //X3_TITSPA
	{ 'Store', .T. }, ; //X3_TITENG
	{ 'Loja', .T. }, ; //X3_DESCRIC
	{ 'Tienda', .T. }, ; //X3_DESCSPA
	{ 'Store', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '002', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D07_DTEMIS', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Data Emissão', .T. }, ; //X3_TITULO
	{ 'Fecha Emisio', .T. }, ; //X3_TITSPA
	{ 'Issue Date', .T. }, ; //X3_TITENG
	{ 'Data emissão doc. entrada', .T. }, ; //X3_DESCRIC
	{ 'Fecha emision doc. entrad', .T. }, ; //X3_DESCSPA
	{ 'Inflow doc issue date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D07_SERIE', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id Controle', .T. }, ; //X3_TITULO
	{ 'Id Control', .T. }, ; //X3_TITSPA
	{ 'Control ID', .T. }, ; //X3_TITENG
	{ 'Id controle da série', .T. }, ; //X3_DESCRIC
	{ 'Id control de serie', .T. }, ; //X3_DESCSPA
	{ 'Series Control ID', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D07_LOCAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazém', .T. }, ; //X3_TITULO
	{ 'Almacen', .T. }, ; //X3_TITSPA
	{ 'Warehouse', .T. }, ; //X3_TITENG
	{ 'Armazém', .T. }, ; //X3_DESCRIC
	{ 'Almacen', .T. }, ; //X3_DESCSPA
	{ 'Warehouse', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "ExistCPO('NNR')", .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D07_ITEM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 4	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Item', .T. }, ; //X3_TITULO
	{ 'Item', .T. }, ; //X3_TITSPA
	{ 'Item', .T. }, ; //X3_TITENG
	{ 'Item do documento', .T. }, ; //X3_DESCRIC
	{ 'Item del documento', .T. }, ; //X3_DESCSPA
	{ 'Document Item', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'D07_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Produto', .T. }, ; //X3_DESCRIC
	{ 'Producto', .T. }, ; //X3_DESCSPA
	{ 'Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "ExistCPO('SB1')", .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ 'S', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D07_DPROD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 40, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Desc. Prod.', .T. }, ; //X3_TITULO
	{ 'Desc. Prod.', .T. }, ; //X3_TITSPA
	{ 'Prod Desc.', .T. }, ; //X3_TITENG
	{ 'Descrição do produto', .T. }, ; //X3_DESCRIC
	{ 'Descripcion del producto', .T. }, ; //X3_DESCSPA
	{ 'Product Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'If(!INCLUI,Posicione("SB1",1,xFilial("SB1")+D07->D07_PRODUT,"B1_DESC") ," ")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione(' + DUPLAS  + 'SB1' + DUPLAS  + ' ,1,xFilial(' + SIMPLES + 'SB1' + SIMPLES + ')+D07->D07_PRODUT,' + DUPLAS  + 'B1_DESC' + DUPLAS  + ')', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'D07_LOTECT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Tienda', .T. }, ; //X3_TITSPA
	{ 'Lot', .T. }, ; //X3_TITENG
	{ 'Lote', .T. }, ; //X3_DESCRIC
	{ 'Lote', .T. }, ; //X3_DESCSPA
	{ 'Lot', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '068', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'D07_NUMLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sub-Lote', .T. }, ; //X3_TITULO
	{ 'Sublote', .T. }, ; //X3_TITSPA
	{ 'Sub-Lot', .T. }, ; //X3_TITENG
	{ 'Sub-Lote', .T. }, ; //X3_DESCRIC
	{ 'Sublote', .T. }, ; //X3_DESCSPA
	{ 'Sub-Lot', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'D07_QTDENT', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Quantidade', .T. }, ; //X3_TITULO
	{ 'Cantidad', .T. }, ; //X3_TITSPA
	{ 'Quantity', .T. }, ; //X3_TITENG
	{ 'Quantidade do produto', .T. }, ; //X3_DESCRIC
	{ 'Cantidad del producto', .T. }, ; //X3_DESCSPA
	{ 'Product Quantity', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(159) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '16', .T. }, ; //X3_ORDEM
	{ 'D07_QTDDIS', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtde Distr', .T. }, ; //X3_TITULO
	{ 'Ctd Distr', .T. }, ; //X3_TITSPA
	{ 'Qty Distr', .T. }, ; //X3_TITENG
	{ 'Quantidade distribuida', .T. }, ; //X3_DESCRIC
	{ 'Cantidad distribuida', .T. }, ; //X3_DESCSPA
	{ 'Distributed Quantity', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '17', .T. }, ; //X3_ORDEM
	{ 'D07_QTDEN2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtde 2UM', .T. }, ; //X3_TITULO
	{ 'Ctd  2UM', .T. }, ; //X3_TITSPA
	{ 'Qty 2UM', .T. }, ; //X3_TITENG
	{ 'Quantidade 2 UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad 2 UM', .T. }, ; //X3_DESCSPA
	{ 'Quantity 2 UM', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '18', .T. }, ; //X3_ORDEM
	{ 'D07_QTDDI2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Dis 2UM', .T. }, ; //X3_TITULO
	{ 'Ct Dis 2UM', .T. }, ; //X3_TITSPA
	{ 'Qt Dis 2UM', .T. }, ; //X3_TITENG
	{ 'Quantidade Distrib 2 UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Distrib 2 UM', .T. }, ; //X3_DESCSPA
	{ 'Qty Distrb 2 UM', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D08
//
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D08_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal del sistema', .T. }, ; //X3_DESCSPA
	{ 'System Branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D08_CODDIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod. Distrib', .T. }, ; //X3_TITULO
	{ 'Cod. Distrib', .T. }, ; //X3_TITSPA
	{ 'Distrb Code', .T. }, ; //X3_TITENG
	{ 'Código da distribuição', .T. }, ; //X3_DESCRIC
	{ 'Codigo de distribucion', .T. }, ; //X3_DESCSPA
	{ 'Distribution Code', .T. }, ; //X3_DESCENG
	{ '999999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D08_PEDIDO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Pedido', .T. }, ; //X3_TITULO
	{ 'Pedido', .T. }, ; //X3_TITSPA
	{ 'Order', .T. }, ; //X3_TITENG
	{ 'Pedido de venda', .T. }, ; //X3_DESCRIC
	{ 'Pedido de venta', .T. }, ; //X3_DESCSPA
	{ 'Sales Order', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D08_CLIENT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cliente', .T. }, ; //X3_TITULO
	{ 'Cliente', .T. }, ; //X3_TITSPA
	{ 'Customer', .T. }, ; //X3_TITENG
	{ 'Cliente', .T. }, ; //X3_DESCRIC
	{ 'Cliente', .T. }, ; //X3_DESCSPA
	{ 'Customer', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "ExistCPO('SA1')"	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SA1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '001', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D08_LOJA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Loja', .T. }, ; //X3_TITULO
	{ 'Tienda', .T. }, ; //X3_TITSPA
	{ 'Store', .T. }, ; //X3_TITENG
	{ 'Loja', .T. }, ; //X3_DESCRIC
	{ 'Tienda', .T. }, ; //X3_DESCSPA
	{ 'Store', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '002', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D08_LOCAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazém', .T. }, ; //X3_TITULO
	{ 'Almacen', .T. }, ; //X3_TITSPA
	{ 'Warehouse', .T. }, ; //X3_TITENG
	{ 'Armazém', .T. }, ; //X3_DESCRIC
	{ 'Almacen', .T. }, ; //X3_DESCSPA
	{ 'Warehouse', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "ExistCPO('NNR')", .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D08_ITEM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Item', .T. }, ; //X3_TITULO
	{ 'Item', .T. }, ; //X3_TITSPA
	{ 'Item', .T. }, ; //X3_TITENG
	{ 'Item do pedid', .T. }, ; //X3_DESCRIC
	{ 'Item del pedido de venta', .T. }, ; //X3_DESCSPA
	{ 'Sales Order Item', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D08_SEQUEN', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Seq. Liber', .T. }, ; //X3_TITULO
	{ 'Sec. Autor', .T. }, ; //X3_TITSPA
	{ 'Seq Author', .T. }, ; //X3_TITENG
	{ 'Seq. liberação pedido', .T. }, ; //X3_DESCRIC
	{ 'Sec. autorizacion pedido', .T. }, ; //X3_DESCSPA
	{ 'Seq order release', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D08_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Produto do ped. de venda', .T. }, ; //X3_DESCRIC
	{ 'Producto de ped. de venta', .T. }, ; //X3_DESCSPA
	{ 'Sales order product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "ExistCPO('SB1')", .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ 'S', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D08_DPROD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 40, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Desc. Prod.', .T. }, ; //X3_TITULO
	{ 'Desc. Prod.', .T. }, ; //X3_TITSPA
	{ 'Prod Desc', .T. }, ; //X3_TITENG
	{ 'Descrição do Produto', .T. }, ; //X3_DESCRIC
	{ 'Descripcion del Producto', .T. }, ; //X3_DESCSPA
	{ 'Product Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'If(!INCLUI,Posicione("SB1",1,xFilial("SB1")+D08->D08_PRODUT,"B1_DESC") ," ")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("SB1",1,xFilial("SB1")+D08->D08_PRODUT,"B1_DESC")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'D08_LOTECT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Tienda', .T. }, ; //X3_TITSPA
	{ 'Lot', .T. }, ; //X3_TITENG
	{ 'Lote', .T. }, ; //X3_DESCRIC
	{ 'Lote', .T. }, ; //X3_DESCSPA
	{ 'Lot', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '068', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D08_NUMLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sub-Lote', .T. }, ; //X3_TITULO
	{ 'Sublote', .T. }, ; //X3_TITSPA
	{ 'Sub-lot', .T. }, ; //X3_TITENG
	{ 'Sub-Lote', .T. }, ; //X3_DESCRIC
	{ 'Sublote', .T. }, ; //X3_DESCSPA
	{ 'Sub-Lot', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'D08_QTDVEN', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Quantidade', .T. }, ; //X3_TITULO
	{ 'Cantidad', .T. }, ; //X3_TITSPA
	{ 'Quantity', .T. }, ; //X3_TITENG
	{ 'Quantidade do produto', .T. }, ; //X3_DESCRIC
	{ 'Cantidad del producto', .T. }, ; //X3_DESCSPA
	{ 'Quantity product', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(159) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'D08_QTDDIS', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtde Distr', .T. }, ; //X3_TITULO
	{ 'Ctd Distr', .T. }, ; //X3_TITSPA
	{ 'Qty Distr', .T. }, ; //X3_TITENG
	{ 'Quantidade distribuída', .T. }, ; //X3_DESCRIC
	{ 'Cantidad distribuida', .T. }, ; //X3_DESCSPA
	{ 'Qty distributed', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'D08_QTDVE2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtde 2UM', .T. }, ; //X3_TITULO
	{ 'Ctd 2UM', .T. }, ; //X3_TITSPA
	{ 'Qty 2UM', .T. }, ; //X3_TITENG
	{ 'Quantidade 2 UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad 2 UM', .T. }, ; //X3_DESCSPA
	{ 'Quantity 2 UM', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '16', .T. }, ; //X3_ORDEM
	{ 'D08_QTDDI2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Dis 2UM', .T. }, ; //X3_TITULO
	{ 'Ct Dis 2UM', .T. }, ; //X3_TITSPA
	{ 'Qt Dis 2UM', .T. }, ; //X3_TITENG
	{ 'Quantidade distribu 2 UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad distribu 2 UM', .T. }, ; //X3_DESCSPA
	{ 'Qty distribute 2 UM', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '17', .T. }, ; //X3_ORDEM
	{ 'D08_QTDEND', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd Endereca', .T. }, ; //X3_TITULO
	{ 'Ctd Ubicada', .T. }, ; //X3_TITSPA
	{ 'Addr Qty', .T. }, ; //X3_TITENG
	{ 'Qtd Enderecada', .T. }, ; //X3_DESCRIC
	{ 'Ctd Ubicada', .T. }, ; //X3_DESCSPA
	{ 'Address Quantity', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '18', .T. }, ; //X3_ORDEM
	{ 'D08_QTDEN2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd Ender 2', .T. }, ; //X3_TITULO
	{ 'Ctd Ubic 2', .T. }, ; //X3_TITSPA
	{ 'Addr Qty 2', .T. }, ; //X3_TITENG
	{ 'Qtd Enderecada 2', .T. }, ; //X3_DESCRIC
	{ 'Ctd Ubicada 2', .T. }, ; //X3_DESCSPA
	{ 'Address Quantity 2', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '19', .T. }, ; //X3_ORDEM
	{ 'D08_ENDER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Endereco', .T. }, ; //X3_TITULO
	{ 'Ubicación', .T. }, ; //X3_TITSPA
	{ 'Address', .T. }, ; //X3_TITENG
	{ 'Endereco blocado.', .T. }, ; //X3_DESCRIC
	{ 'Ubicación bloqueada.', .T. }, ; //X3_DESCSPA
	{ 'Blocked Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D09
//
aAdd( aSX3, { ;
	{ 'D09', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D09_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal del sistema', .T. }, ; //X3_DESCSPA
	{ 'System branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D09', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D09_CODDIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod. Distrib', .T. }, ; //X3_TITULO
	{ 'Cod. Distrib', .T. }, ; //X3_TITSPA
	{ 'Distr Code', .T. }, ; //X3_TITENG
	{ 'Código da distribuiçao', .T. }, ; //X3_DESCRIC
	{ 'Codigo de distribucion', .T. }, ; //X3_DESCSPA
	{ 'Distribution Code', .T. }, ; //X3_DESCENG
	{ '999999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D09', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D09_LOCAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazém', .T. }, ; //X3_TITULO
	{ 'Almacen', .T. }, ; //X3_TITSPA
	{ 'Warehouse', .T. }, ; //X3_TITENG
	{ 'Armazém', .T. }, ; //X3_DESCRIC
	{ 'Almacen', .T. }, ; //X3_DESCSPA
	{ 'Warehouse', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "ExistCPO('NNR')", .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D09', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D09_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Produto', .T. }, ; //X3_DESCRIC
	{ 'Producto', .T. }, ; //X3_DESCSPA
	{ 'Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "ExistCPO('SB1')", .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ 'S', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D09', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D09_DPROD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 40, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Desc. Prod.', .T. }, ; //X3_TITULO
	{ 'Desc. Prod.', .T. }, ; //X3_TITSPA
	{ 'Prod Desc', .T. }, ; //X3_TITENG
	{ 'Descrição do produto', .T. }, ; //X3_DESCRIC
	{ 'Descripcion del producto', .T. }, ; //X3_DESCSPA
	{ 'Product description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'If(!INCLUI,Posicione("SB1",1,xFilial("SB1")+D09->D09_PRODUT,"B1_DESC") ," ")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("SB1",1,xFilial("SB1")+D09->D09_PRODUT,"B1_DESC")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ ''	 ,.T. }, ; //X3_FOLDER
	{ ''	 ,.T. }, ; //X3_CONDSQL
	{ ''	 ,.T. }, ; //X3_CHKSQL
	{ 'N'	 ,.T. }, ; //X3_IDXSRV
	{ ''	 ,.T. }, ; //X3_ORTOGRA
	{ ''	 ,.T. }, ; //X3_TELA
	{ '1'	 ,.T. }, ; //X3_POSLGT
	{ 'N'	 ,.T. }, ; //X3_IDXFLD
	{ ''	 ,.T. }, ; //X3_AGRUP
	{ 'N'	 ,.T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D09', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D09_QTDADI', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Quantidade', .T. }, ; //X3_TITULO
	{ 'Cantidad', .T. }, ; //X3_TITSPA
	{ 'Quantity', .T. }, ; //X3_TITENG
	{ 'Quantidade à distribuir', .T. }, ; //X3_DESCRIC
	{ 'Cantidad por distribuir', .T. }, ; //X3_DESCSPA
	{ 'Quantity to distribute', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(159) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D09', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D09_QTDDIS', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtde Distr', .T. }, ; //X3_TITULO
	{ 'Ctd Distr', .T. }, ; //X3_TITSPA
	{ 'Qty Distr', .T. }, ; //X3_TITENG
	{ 'Quantidade distribuída', .T. }, ; //X3_DESCRIC
	{ 'Cantidad distribuida', .T. }, ; //X3_DESCSPA
	{ 'Qty distributed', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D09', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D09_QTDAD2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtde 2UM', .T. }, ; //X3_TITULO
	{ 'Ctd 2UM', .T. }, ; //X3_TITSPA
	{ 'Qty 2UM', .T. }, ; //X3_TITENG
	{ 'Qtd 2 UM à distribuir', .T. }, ; //X3_DESCRIC
	{ 'Ctd 2 UM por distribuir', .T. }, ; //X3_DESCSPA
	{ 'Qty 2 UM to distribute', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D09', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D09_QTDDI2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Dis 2UM', .T. }, ; //X3_TITULO
	{ 'Ct Dis 2UM', .T. }, ; //X3_TITSPA
	{ 'Qt Dis 2UM', .T. }, ; //X3_TITENG
	{ 'Quantidade distrib. 2 UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad distrib. 2 UM', .T. }, ; //X3_DESCSPA
	{ 'Qty distribute 2 UM', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D10
//
aAdd( aSX3, { ;
	{ 'D10', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D10_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal del sistema', .T. }, ; //X3_DESCSPA
	{ 'System Branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D10', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D10_CLIENT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cliente', .T. }, ; //X3_TITULO
	{ 'Cliente', .T. }, ; //X3_TITSPA
	{ 'Customer', .T. }, ; //X3_TITENG
	{ 'Cliente', .T. }, ; //X3_DESCRIC
	{ 'Cliente', .T. }, ; //X3_DESCSPA
	{ 'Customer', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SA1") .And. ExistChav("D10",M->D10_CLIENT+M->D10_LOJA+M->D10_LOCAL)' , .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_F3
	{ 'SA1', .T. }, ; //X3_RELACAO
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '001', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D10', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D10_LOJA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Loja', .T. }, ; //X3_TITULO
	{ 'Tienda', .T. }, ; //X3_TITSPA
	{ 'Store', .T. }, ; //X3_TITENG
	{ 'Loja', .T. }, ; //X3_DESCRIC
	{ 'Tienda', .T. }, ; //X3_DESCSPA
	{ 'Store', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistChav("D10",M->D10_CLIENT+M->D10_LOJA+M->D10_LOCAL)', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '002', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D10', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D10_LOCAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazém', .T. }, ; //X3_TITULO
	{ 'Almacen', .T. }, ; //X3_TITSPA
	{ 'Warehouse', .T. }, ; //X3_TITENG
	{ 'Armazém', .T. }, ; //X3_DESCRIC
	{ 'Almacen', .T. }, ; //X3_DESCSPA
	{ 'Warehouse', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO(' + SIMPLES + 'NNR' + SIMPLES + ') .And. ExistChav(' + DUPLAS  + 'D10' + DUPLAS  + ' ,M->D10_CLIENT+M->D10_LOJA+M->D10_LOCAL)' , .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D10', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D10_ENDER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Endereço', .T. }, ; //X3_TITULO
	{ 'Direccion', .T. }, ; //X3_TITSPA
	{ 'Address', .T. }, ; //X3_TITENG
	{ 'Endereço blocado.', .T. }, ; //X3_DESCRIC
	{ 'Direccion en  bloque', .T. }, ; //X3_DESCSPA
	{ 'Blocked Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SBE",M->D10_LOCAL+M->D10_ENDER) .And. WMSA327VTE()', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D11
//
aAdd( aSX3, { ;
	{ 'D11', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D11_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial', .T. }, ; //X3_DESCRIC
	{ 'Sucursal', .T. }, ; //X3_DESCSPA
	{ 'Branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D11', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D11_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto Prin', .T. }, ; //X3_TITULO
	{ 'Producto Pri', .T. }, ; //X3_TITSPA
	{ 'Main Prod', .T. }, ; //X3_TITENG
	{ 'Produto principal', .T. }, ; //X3_DESCRIC
	{ 'Producto principal', .T. }, ; //X3_DESCSPA
	{ 'Main Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SB5")', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB5', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D11', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D11_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prod. Orig.', .T. }, ; //X3_TITULO
	{ 'Prod. Orig.', .T. }, ; //X3_TITSPA
	{ 'Orig Prod', .T. }, ; //X3_TITENG
	{ 'Produto Origem', .T. }, ; //X3_DESCRIC
	{ 'Producto Origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SB5")', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ 'S', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D11', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D11_DPRDOR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 30, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Desc Origem', .T. }, ; //X3_TITULO
	{ 'Desc Origen', .T. }, ; //X3_TITSPA
	{ 'Origin Desc', .T. }, ; //X3_TITENG
	{ 'Desc. Produto Origem', .T. }, ; //X3_DESCRIC
	{ 'Desc. Producto Origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Product Desc', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Posicione("SB1",1,xFilial("SB1")+D11->D11_PRDORI,"SB1->B1_DESC")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("SB1",1,xFilial("SB1")+D11->D11_PRDORI,"SB1->B1_DESC")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D11', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D11_PRDCMP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Componente', .T. }, ; //X3_TITULO
	{ 'Componente', .T. }, ; //X3_TITSPA
	{ 'Component', .T. }, ; //X3_TITENG
	{ 'Produto Componente', .T. }, ; //X3_DESCRIC
	{ 'Producto Componente', .T. }, ; //X3_DESCSPA
	{ 'Product Component', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SB5")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB5', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ 'S', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D11', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D11_DPCOMP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 30, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Desc. Comp.', .T. }, ; //X3_TITULO
	{ 'Desc. Comp.', .T. }, ; //X3_TITSPA
	{ 'Comp Disc', .T. }, ; //X3_TITENG
	{ 'Descrição do Componente', .T. }, ; //X3_DESCRIC
	{ 'Descripcion de Componente', .T. }, ; //X3_DESCSPA
	{ 'Component Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'IIf(INCLUI,"",Posicione("SB1",1,xFilial("SB1")+D11->D11_PRDCMP,"SB1->B1_DESC"))', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("SB1",1,xFilial("SB1")+D11->D11_PRDCMP,"SB1->B1_DESC")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D11', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D11_QTMULT', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd Multipla', .T. }, ; //X3_TITULO
	{ 'Ctd Multiple', .T. }, ; //X3_TITSPA
	{ 'Multiple Qty', .T. }, ; //X3_TITENG
	{ 'Qtd Multipla', .T. }, ; //X3_DESCRIC
	{ 'Ctd Multiple', .T. }, ; //X3_DESCSPA
	{ 'Multiple Quantity', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(159) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D11', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D11_SEQUEN', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sequencial', .T. }, ; //X3_TITULO
	{ 'Secuencial', .T. }, ; //X3_TITSPA
	{ 'Sequential', .T. }, ; //X3_TITENG
	{ 'Sequencial', .T. }, ; //X3_DESCRIC
	{ 'Secuencial', .T. }, ; //X3_DESCSPA
	{ 'Sequential', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'GETSXENUM("D11","D11_SEQUEN")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D11', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D11_RATEIO', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ '% Rateio', .T. }, ; //X3_TITULO
	{ '% Prorrateo', .T. }, ; //X3_TITSPA
	{ '% Apportion', .T. }, ; //X3_TITENG
	{ 'Porcentagem de rateio', .T. }, ; //X3_DESCRIC
	{ 'Porcentaje del prorrateo', .T. }, ; //X3_DESCSPA
	{ 'Percentage of apportion', .T. }, ; //X3_DESCENG
	{ '@E 999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ 'Positivo()', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D12
//
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D12_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial', .T. }, ; //X3_DESCRIC
	{ 'Sucursal', .T. }, ; //X3_DESCSPA
	{ 'Branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D12_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Produto', .T. }, ; //X3_DESCRIC
	{ 'Producto', .T. }, ; //X3_DESCSPA
	{ 'Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SB1")'												, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D12_DPROD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 40, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Des. Produto', .T. }, ; //X3_TITULO
	{ 'Des.Producto', .T. }, ; //X3_TITSPA
	{ 'Product Desc', .T. }, ; //X3_TITENG
	{ 'Descrição do Produto', .T. }, ; //X3_DESCRIC
	{ 'Descripcion del Producto', .T. }, ; //X3_DESCSPA
	{ 'Product Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Posicione("SB1",1,xFilial("SB1")+D12_PRODUT,"SB1->B1_DESC")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("SB1",1,xFilial("SB1")+D12_PRODUT,"SB1->B1_DESC")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D12_LOTECT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Lote', .T. }, ; //X3_TITSPA
	{ 'Lot', .T. }, ; //X3_TITENG
	{ 'Lote', .T. }, ; //X3_DESCRIC
	{ 'Lote', .T. }, ; //X3_DESCSPA
	{ 'Lot', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '068', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D12_NUMLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sub-Lote', .T. }, ; //X3_TITULO
	{ 'SubLote', .T. }, ; //X3_TITSPA
	{ 'Sub-Lot', .T. }, ; //X3_TITENG
	{ 'Sub-Lote', .T. }, ; //X3_DESCRIC
	{ 'SubLote', .T. }, ; //X3_DESCSPA
	{ 'Sub-Lot', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D12_NUMSER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Num Série', .T. }, ; //X3_TITULO
	{ 'Num Serie', .T. }, ; //X3_TITSPA
	{ 'Series Num', .T. }, ; //X3_TITENG
	{ 'Num Série do Produto', .T. }, ; //X3_DESCRIC
	{ 'Num Serie del Producto', .T. }, ; //X3_DESCSPA
	{ 'Product Series Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D12_CODVOL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód. Volume', .T. }, ; //X3_TITULO
	{ 'Cod. Volumen', .T. }, ; //X3_TITSPA
	{ 'Volume Code', .T. }, ; //X3_TITENG
	{ 'Código do Volume', .T. }, ; //X3_DESCRIC
	{ 'Codigo del Volumen', .T. }, ; //X3_DESCSPA
	{ 'Volume Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D12_IDVOLU', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id Volume', .T. }, ; //X3_TITULO
	{ 'Id Volumen', .T. }, ; //X3_TITSPA
	{ 'Volume ID', .T. }, ; //X3_TITENG
	{ 'Identificador do Volume', .T. }, ; //X3_DESCRIC
	{ 'Identificador del Volumen', .T. }, ; //X3_DESCSPA
	{ 'Volume Idenfier', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D12_IDUNIT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id Unitiz', .T. }, ; //X3_TITULO
	{ 'Id Unitiz', .T. }, ; //X3_TITSPA
	{ 'Unitiz ID', .T. }, ; //X3_TITENG
	{ 'Identificador Unitizador', .T. }, ; //X3_DESCRIC
	{ 'Identificador Unitizador', .T. }, ; //X3_DESCSPA
	{ 'Unitizer Identifier', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D12_DOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Documento', .T. }, ; //X3_TITULO
	{ 'Documento', .T. }, ; //X3_TITSPA
	{ 'Document', .T. }, ; //X3_TITENG
	{ 'Documento', .T. }, ; //X3_DESCRIC
	{ 'Documento', .T. }, ; //X3_DESCSPA
	{ 'Document', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '018', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'D12_SDOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Série Docto', .T. }, ; //X3_TITULO
	{ 'Serie Docto', .T. }, ; //X3_TITSPA
	{ 'Doc Series', .T. }, ; //X3_TITENG
	{ 'Série do Documento', .T. }, ; //X3_DESCRIC
	{ 'Serie del Documento', .T. }, ; //X3_DESCSPA
	{ 'Document Series', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D12_CLIFOR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód Cli/For', .T. }, ; //X3_TITULO
	{ 'Cod Cli/Prov', .T. }, ; //X3_TITSPA
	{ 'Code Cus/Sup', .T. }, ; //X3_TITENG
	{ 'Código Cliente/Fornecedor', .T. }, ; //X3_DESCRIC
	{ 'Codigo Cliente/Proveedor', .T. }, ; //X3_DESCSPA
	{ 'Customer/Supplier Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '001', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'D12_LOJA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Loja', .T. }, ; //X3_TITULO
	{ 'Tienda', .T. }, ; //X3_TITSPA
	{ 'Store', .T. }, ; //X3_TITENG
	{ 'Loja', .T. }, ; //X3_DESCRIC
	{ 'Tienda', .T. }, ; //X3_DESCSPA
	{ 'Store', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '002', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'D12_SERIE', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id Controle', .T. }, ; //X3_TITULO
	{ 'Id Control', .T. }, ; //X3_TITSPA
	{ 'Control ID', .T. }, ; //X3_TITENG
	{ 'Id Controle Série', .T. }, ; //X3_DESCRIC
	{ 'Id Control Serie', .T. }, ; //X3_DESCSPA
	{ 'Control ID Series', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'D12_CARGA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Carga', .T. }, ; //X3_TITULO
	{ 'Carga', .T. }, ; //X3_TITSPA
	{ 'Load', .T. }, ; //X3_TITENG
	{ 'Carga', .T. }, ; //X3_DESCRIC
	{ 'Carga', .T. }, ; //X3_DESCSPA
	{ 'Load', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '16', .T. }, ; //X3_ORDEM
	{ 'D12_STATUS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Status RF', .T. }, ; //X3_TITULO
	{ 'Estatus RF', .T. }, ; //X3_TITSPA
	{ 'RF Status', .T. }, ; //X3_TITENG
	{ 'Status Radio Frequencia', .T. }, ; //X3_DESCRIC
	{ 'Estatus Radiofrecuencia', .T. }, ; //X3_DESCSPA
	{ 'Radio Frequency Status', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("01234")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '0=Estornada;1=Executada;2=Interrompida;3=Em Execução;4=A Executar', .T. }, ; //X3_CBOX
	{ '0=Estornada;1=Ejecutada;2=Interrumpido;3=Em Execução;4=Por Ejecutar', .T. }, ; //X3_CBOXSPA
	{ '0=Estornada;1=Run;2=Interrupted;3=In Execution;4=To Run', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '17', .T. }, ; //X3_ORDEM
	{ 'D12_DTGERA', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt Ger Movto', .T. }, ; //X3_TITULO
	{ 'Fc Gen Movto', .T. }, ; //X3_TITSPA
	{ 'Dt Gen Trans', .T. }, ; //X3_TITENG
	{ 'Data Geração do Movimento', .T. }, ; //X3_DESCRIC
	{ 'Fch Generacion Movimiento', .T. }, ; //X3_DESCSPA
	{ 'Transaction Generation Dt', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '18', .T. }, ; //X3_ORDEM
	{ 'D12_HRGERA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hr Ger Movto', .T. }, ; //X3_TITULO
	{ 'Hr Gen Movto', .T. }, ; //X3_TITSPA
	{ 'Tm Gen Trans', .T. }, ; //X3_TITENG
	{ 'Hora Geração Movimento', .T. }, ; //X3_DESCRIC
	{ 'Hora Generacion Movimient', .T. }, ; //X3_DESCSPA
	{ 'Transaction Generation Ti', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '19', .T. }, ; //X3_ORDEM
	{ 'D12_SEQPRI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Seq. Exec', .T. }, ; //X3_TITULO
	{ 'Sec. Ejec', .T. }, ; //X3_TITSPA
	{ 'Exec Seq', .T. }, ; //X3_TITENG
	{ 'Seq. Execução Serviço', .T. }, ; //X3_DESCRIC
	{ 'Sec. Ejecucion Servicio', .T. }, ; //X3_DESCSPA
	{ 'Service Execution Seq', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '20', .T. }, ; //X3_ORDEM
	{ 'D12_PRIORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 45, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prioridade', .T. }, ; //X3_TITULO
	{ 'Prioridad', .T. }, ; //X3_TITSPA
	{ 'Priority', .T. }, ; //X3_TITENG
	{ 'Prioridade de Convocação', .T. }, ; //X3_DESCRIC
	{ 'Prioridad de Convocacion', .T. }, ; //X3_DESCSPA
	{ 'Convocation Priority', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '21', .T. }, ; //X3_ORDEM
	{ 'D12_SERVIC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód. Serviço', .T. }, ; //X3_TITULO
	{ 'Cod.Servicio', .T. }, ; //X3_TITSPA
	{ 'Service Code', .T. }, ; //X3_TITENG
	{ 'Código do Serviço', .T. }, ; //X3_DESCRIC
	{ 'Codigo del Servicio', .T. }, ; //X3_DESCSPA
	{ 'Service Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("DC5")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'DC5', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '22', .T. }, ; //X3_ORDEM
	{ 'D12_DESSER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 55, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Des. Serviço', .T. }, ; //X3_TITULO
	{ 'Des.Servicio', .T. }, ; //X3_TITSPA
	{ 'Serv Desc', .T. }, ; //X3_TITENG
	{ 'Descrição do Serviço', .T. }, ; //X3_DESCRIC
	{ 'Descripcion del Servicio', .T. }, ; //X3_DESCSPA
	{ 'Service Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Tabela("L4",D12->D12_SERVIC,.F.)', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Tabela("L4",D12->D12_SERVIC,.F.)', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '23', .T. }, ; //X3_ORDEM
	{ 'D12_TAREFA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód. Tarefa', .T. }, ; //X3_TITULO
	{ 'Cod. Tarea', .T. }, ; //X3_TITSPA
	{ 'Task Code', .T. }, ; //X3_TITENG
	{ 'Código da Tarefa', .T. }, ; //X3_DESCRIC
	{ 'Codigo de Tarea', .T. }, ; //X3_DESCSPA
	{ 'Task Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "ExistCpo('DC6')"														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'DC6', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '24', .T. }, ; //X3_ORDEM
	{ 'D12_DESTAR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 55, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Des. Tarefa', .T. }, ; //X3_TITULO
	{ 'Des. Tarea', .T. }, ; //X3_TITSPA
	{ 'Task Desc', .T. }, ; //X3_TITENG
	{ 'Descrição da Tarefa', .T. }, ; //X3_DESCRIC
	{ 'Descripcion de Tarea', .T. }, ; //X3_DESCSPA
	{ 'Task Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Tabela("L2",D12->D12_TAREFA,.F.)', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Tabela("L2",D12->D12_TAREFA,.F.)', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '25', .T. }, ; //X3_ORDEM
	{ 'D12_ORDTAR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Ord. Tarefa', .T. }, ; //X3_TITULO
	{ 'Ord. Tarea', .T. }, ; //X3_TITSPA
	{ 'Task Order', .T. }, ; //X3_TITENG
	{ 'Ordem da Tarefa', .T. }, ; //X3_DESCRIC
	{ 'Orden de Tarea', .T. }, ; //X3_DESCSPA
	{ 'Task Order', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '26', .T. }, ; //X3_ORDEM
	{ 'D12_ATIVID', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód. Ativid', .T. }, ; //X3_TITULO
	{ 'Cod. Activid', .T. }, ; //X3_TITSPA
	{ 'Activity Cod', .T. }, ; //X3_TITENG
	{ 'Código da Atividade', .T. }, ; //X3_DESCRIC
	{ 'Codigo de Actividad', .T. }, ; //X3_DESCSPA
	{ 'Activity Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '27', .T. }, ; //X3_ORDEM
	{ 'D12_DESATI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 55, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Des. Ativid', .T. }, ; //X3_TITULO
	{ 'Des. Activid', .T. }, ; //X3_TITSPA
	{ 'Activ Desc', .T. }, ; //X3_TITENG
	{ 'Descrição da Atividade', .T. }, ; //X3_DESCRIC
	{ 'Descripcion de Actividad', .T. }, ; //X3_DESCSPA
	{ 'Activity Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Tabela("L3",D12->D12_ATIVID,.F.)', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Tabela("L3",D12->D12_ATIVID,.F.)', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '28', .T. }, ; //X3_ORDEM
	{ 'D12_ORDATI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Ord. Ativid', .T. }, ; //X3_TITULO
	{ 'Ord. Activid', .T. }, ; //X3_TITSPA
	{ 'Activity Ord', .T. }, ; //X3_TITENG
	{ 'Ordem da Atividade', .T. }, ; //X3_DESCRIC
	{ 'Orden de Actividad', .T. }, ; //X3_DESCSPA
	{ 'Activity Order', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '29', .T. }, ; //X3_ORDEM
	{ 'D12_TM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'TP Movimento', .T. }, ; //X3_TITULO
	{ 'TP Movimient', .T. }, ; //X3_TITSPA
	{ 'Transct Type', .T. }, ; //X3_TITENG
	{ 'Tipo Movimento', .T. }, ; //X3_DESCRIC
	{ 'Tipo Movimiento', .T. }, ; //X3_DESCSPA
	{ 'Transaction Type', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '30', .T. }, ; //X3_ORDEM
	{ 'D12_QTDORI', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Origem', .T. }, ; //X3_TITULO
	{ 'Ct Origen', .T. }, ; //X3_TITSPA
	{ 'Qty Origin', .T. }, ; //X3_TITENG
	{ 'Quantidade Origem', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(159) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '31', .T. }, ; //X3_ORDEM
	{ 'D12_QTDOR2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Ori 2UM', .T. }, ; //X3_TITULO
	{ 'Ct Ori 2UM', .T. }, ; //X3_TITSPA
	{ 'Qty Ori 2UM', .T. }, ; //X3_TITENG
	{ 'Quantidade Origem 2UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Origen 2UM', .T. }, ; //X3_DESCSPA
	{ 'Origin Quantity 2UM', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '32', .T. }, ; //X3_ORDEM
	{ 'D12_QTDMOV', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Movimento', .T. }, ; //X3_TITULO
	{ 'Ct Movimient', .T. }, ; //X3_TITSPA
	{ 'Qty Transact', .T. }, ; //X3_TITENG
	{ 'Quantidade Movimento', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Movimiento', .T. }, ; //X3_DESCSPA
	{ 'Transaction Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(159) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '33', .T. }, ; //X3_ORDEM
	{ 'D12_QTDMO2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Mov 2UM', .T. }, ; //X3_TITULO
	{ 'Ct Mov 2UM', .T. }, ; //X3_TITSPA
	{ 'Qty Trans2UM', .T. }, ; //X3_TITENG
	{ 'Quantidade Movimento 2UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Movimiento 2UM', .T. }, ; //X3_DESCSPA
	{ 'Transaction Quantity 2UM', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '34', .T. }, ; //X3_ORDEM
	{ 'D12_QTDLID', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Lida', .T. }, ; //X3_TITULO
	{ 'Ct Leida', .T. }, ; //X3_TITSPA
	{ 'Read Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade Lida', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Leida', .T. }, ; //X3_DESCSPA
	{ 'Read Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '35', .T. }, ; //X3_ORDEM
	{ 'D12_QTDLI2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Lid 2UM', .T. }, ; //X3_TITULO
	{ 'Ct Leid 2UM', .T. }, ; //X3_TITSPA
	{ 'Qty Net 2UM', .T. }, ; //X3_TITENG
	{ 'Quantidade Lida 2UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Leida 2UM', .T. }, ; //X3_DESCSPA
	{ 'Read Quantity 2UM', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '36', .T. }, ; //X3_ORDEM
	{ 'D12_LOCORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazem Orig', .T. }, ; //X3_TITULO
	{ 'Almacen Orig', .T. }, ; //X3_TITSPA
	{ 'Orig Wareh', .T. }, ; //X3_TITENG
	{ 'Armazém Origem', .T. }, ; //X3_DESCRIC
	{ 'Almacen Origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Warehouse', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("NNR")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '37', .T. }, ; //X3_ORDEM
	{ 'D12_ENDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'End. Origem', .T. }, ; //X3_TITULO
	{ 'Dir. Origen', .T. }, ; //X3_TITSPA
	{ 'Origin Addre', .T. }, ; //X3_TITENG
	{ 'Endereço Origem', .T. }, ; //X3_DESCRIC
	{ 'Direccion Origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("SBE",M->D12_LOCAL+M->D12_ENDER)', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '38', .T. }, ; //X3_ORDEM
	{ 'D12_LOCDES', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazém Dest', .T. }, ; //X3_TITULO
	{ 'Almacen Dest', .T. }, ; //X3_TITSPA
	{ 'Targ Wareh', .T. }, ; //X3_TITENG
	{ 'Armazém Destino', .T. }, ; //X3_DESCRIC
	{ 'Almacen Destino', .T. }, ; //X3_DESCSPA
	{ 'Target Warehouse', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("NNR")', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '39', .T. }, ; //X3_ORDEM
	{ 'D12_ENDDES', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'End. Destino', .T. }, ; //X3_TITULO
	{ 'Dir. Destino', .T. }, ; //X3_TITSPA
	{ 'Target Addre', .T. }, ; //X3_TITENG
	{ 'Endereço Destino', .T. }, ; //X3_DESCRIC
	{ 'Direccion Destino', .T. }, ; //X3_DESCSPA
	{ 'Target Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("SBE",M->D12_LOCAL+M->D12_ENDER)', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '40', .T. }, ; //X3_ORDEM
	{ 'D12_DATINI', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt Ini Movto', .T. }, ; //X3_TITULO
	{ 'Fc Ini Movto', .T. }, ; //X3_TITSPA
	{ 'DtEnd TransT', .T. }, ; //X3_TITENG
	{ 'Data Inicio Movimento', .T. }, ; //X3_DESCRIC
	{ 'Fecha Inicio Movimiento', .T. }, ; //X3_DESCSPA
	{ 'Transaction Start Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '41', .T. }, ; //X3_ORDEM
	{ 'D12_HORINI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hr Ini Movto', .T. }, ; //X3_TITULO
	{ 'Hr Ini Movto', .T. }, ; //X3_TITSPA
	{ 'St Tm Trans', .T. }, ; //X3_TITENG
	{ 'Hora Inicio Movimento', .T. }, ; //X3_DESCRIC
	{ 'Hora Inicio Movimiento', .T. }, ; //X3_DESCSPA
	{ 'Transaction Start Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '42', .T. }, ; //X3_ORDEM
	{ 'D12_DATFIM', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt Fim Movto', .T. }, ; //X3_TITULO
	{ 'Fc Fin Movto', .T. }, ; //X3_TITSPA
	{ 'DtEnd TransT', .T. }, ; //X3_TITENG
	{ 'Data Fim Movimento', .T. }, ; //X3_DESCRIC
	{ 'Fecha Fin Movimiento', .T. }, ; //X3_DESCSPA
	{ 'Transaction End Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '43', .T. }, ; //X3_ORDEM
	{ 'D12_HORFIM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hr Fim Movto', .T. }, ; //X3_TITULO
	{ 'Hr Fin Movto', .T. }, ; //X3_TITSPA
	{ 'End Tm Trans', .T. }, ; //X3_TITENG
	{ 'Hora Fim Movimento', .T. }, ; //X3_DESCRIC
	{ 'Hora Fin Movimiento', .T. }, ; //X3_DESCSPA
	{ 'Transaction End Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '44', .T. }, ; //X3_ORDEM
	{ 'D12_TMPMOV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tempo Movto', .T. }, ; //X3_TITULO
	{ 'Tiempo Movto', .T. }, ; //X3_TITSPA
	{ 'Movement Tim', .T. }, ; //X3_TITENG
	{ 'Tempo Movimento', .T. }, ; //X3_DESCRIC
	{ 'Tiempo Movimiento', .T. }, ; //X3_DESCSPA
	{ 'Transaction Time', .T. }, ; //X3_DESCENG
	{ '999:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'CalcTmpMov(D12->D12_DATINI,D12->D12_DATFIM,D12->D12_HORINI,D12->D12_HORFIM,3)' , .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'CalcTmpMov(D12->D12_DATINI,D12->D12_DATFIM,D12->D12_HORINI,D12->D12_HORFIM,3)' , .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '45', .T. }, ; //X3_ORDEM
	{ 'D12_RHFUNC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 5	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Função RH', .T. }, ; //X3_TITULO
	{ 'Funcion RRHH', .T. }, ; //X3_TITSPA
	{ 'HR Function', .T. }, ; //X3_TITENG
	{ 'Função RH', .T. }, ; //X3_DESCRIC
	{ 'Funcion RRHH', .T. }, ; //X3_DESCSPA
	{ 'HR Function', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '46', .T. }, ; //X3_ORDEM
	{ 'D12_RECHUM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Rec. Humano', .T. }, ; //X3_TITULO
	{ 'Rec. Humano', .T. }, ; //X3_TITSPA
	{ 'Human Res', .T. }, ; //X3_TITENG
	{ 'Recurso Humano', .T. }, ; //X3_DESCRIC
	{ 'Recurso Humano', .T. }, ; //X3_DESCSPA
	{ 'Human Resouce', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '47', .T. }, ; //X3_ORDEM
	{ 'D12_NOMREC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 30, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Nom. Recurso', .T. }, ; //X3_TITULO
	{ 'Nom. Recurso', .T. }, ; //X3_TITSPA
	{ 'Resource Nam', .T. }, ; //X3_TITENG
	{ 'Nome do Recurso', .T. }, ; //X3_DESCRIC
	{ 'Nombre del Recurso', .T. }, ; //X3_DESCSPA
	{ 'Resource Name', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ "IIf(!Empty(D12->D12_RECHUM),Posicione('DCD',1,xFilial('DCD')+D12->D12_RECHUM,'DCD_NOMFUN'),'')", .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ "Posicione('DCD' ,1,xFilial('DCD')+D12->D12_RECHUM,'DCD_NOMFUN')", .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '48', .T. }, ; //X3_ORDEM
	{ 'D12_RECFIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Rec. Físico', .T. }, ; //X3_TITULO
	{ 'Rec. Fisico', .T. }, ; //X3_TITSPA
	{ 'Physical Res', .T. }, ; //X3_TITENG
	{ 'Recurso Físico', .T. }, ; //X3_DESCRIC
	{ 'Recurso Fisico', .T. }, ; //X3_DESCSPA
	{ 'Physical Resource', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '49', .T. }, ; //X3_ORDEM
	{ 'D12_ORIGEM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Origem Movto', .T. }, ; //X3_TITULO
	{ 'Origen Movto', .T. }, ; //X3_TITSPA
	{ 'Trans Origin', .T. }, ; //X3_TITENG
	{ 'Origem Movimento', .T. }, ; //X3_DESCRIC
	{ 'Origen Movimiento', .T. }, ; //X3_DESCSPA
	{ 'Transaction Origin', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '50', .T. }, ; //X3_ORDEM
	{ 'D12_ANOMAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod Anomalia', .T. }, ; //X3_TITULO
	{ 'Cod Anomalia', .T. }, ; //X3_TITSPA
	{ 'Anomaly Code', .T. }, ; //X3_TITENG
	{ 'Código da Anomalia', .T. }, ; //X3_DESCRIC
	{ 'Codigo de  Anomalia', .T. }, ; //X3_DESCSPA
	{ 'Annomaly Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '51', .T. }, ; //X3_ORDEM
	{ 'D12_IDDCF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id DCF', .T. }, ; //X3_TITULO
	{ 'Id DCF', .T. }, ; //X3_TITSPA
	{ 'Id DCF', .T. }, ; //X3_TITENG
	{ 'Identificador DCF', .T. }, ; //X3_DESCRIC
	{ 'Identificador DCF', .T. }, ; //X3_DESCSPA
	{ 'DCF Idenfier', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '52', .T. }, ; //X3_ORDEM
	{ 'D12_IDMOV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id Movimento', .T. }, ; //X3_TITULO
	{ 'Id Movimient', .T. }, ; //X3_TITSPA
	{ 'Movement ID', .T. }, ; //X3_TITENG
	{ 'Identificador Movimento', .T. }, ; //X3_DESCRIC
	{ 'Identificador Movimiento', .T. }, ; //X3_DESCSPA
	{ 'Transaction Idenfier', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '53', .T. }, ; //X3_ORDEM
	{ 'D12_NUMSEQ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sequencial', .T. }, ; //X3_TITULO
	{ 'Secuencial', .T. }, ; //X3_TITSPA
	{ 'Sequential', .T. }, ; //X3_TITENG
	{ 'Identificador Sequencial', .T. }, ; //X3_DESCRIC
	{ 'Identificador Secuencial', .T. }, ; //X3_DESCSPA
	{ 'Sequential Identifier', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '54', .T. }, ; //X3_ORDEM
	{ 'D12_MAPSEP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Map Sep', .T. }, ; //X3_TITULO
	{ 'Map Sep', .T. }, ; //X3_TITSPA
	{ 'Sep Map', .T. }, ; //X3_TITENG
	{ 'Mapa Separação', .T. }, ; //X3_DESCRIC
	{ 'Mapa Separacion', .T. }, ; //X3_DESCSPA
	{ 'Separation Map', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '55', .T. }, ; //X3_ORDEM
	{ 'D12_MAPCON', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Map Consolid', .T. }, ; //X3_TITULO
	{ 'Map Consolid', .T. }, ; //X3_TITSPA
	{ 'Consol Map', .T. }, ; //X3_TITENG
	{ 'Mapa Sep. Consolidado', .T. }, ; //X3_DESCRIC
	{ 'Mapa Sep. Consolidado', .T. }, ; //X3_DESCSPA
	{ 'Consolidated Sep. Map', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '56', .T. }, ; //X3_ORDEM
	{ 'D12_MAPTIP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tipo Mapa', .T. }, ; //X3_TITULO
	{ 'Tipo Mapa', .T. }, ; //X3_TITSPA
	{ 'Map Type', .T. }, ; //X3_TITENG
	{ 'Tipo Mapa', .T. }, ; //X3_DESCRIC
	{ 'Tipo Mapa', .T. }, ; //X3_DESCSPA
	{ 'Map Type', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Unitário;2=Caixa', .T. }, ; //X3_CBOX
	{ '1=Unitario;2=Caja', .T. }, ; //X3_CBOXSPA
	{ '1=Unit;2=Cash', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '57', .T. }, ; //X3_ORDEM
	{ 'D12_RECCON', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Rec. Conf.', .T. }, ; //X3_TITULO
	{ 'Rec. Verif.', .T. }, ; //X3_TITSPA
	{ 'Conf. Res', .T. }, ; //X3_TITENG
	{ 'Recurso Conferencia Mapa', .T. }, ; //X3_DESCRIC
	{ 'Recurso Verificacion Mapa', .T. }, ; //X3_DESCSPA
	{ 'Map Check Resource', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '58', .T. }, ; //X3_ORDEM
	{ 'D12_RECEMB', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Rec Embal.', .T. }, ; //X3_TITULO
	{ 'Rec Embal.', .T. }, ; //X3_TITSPA
	{ 'Package Res', .T. }, ; //X3_TITENG
	{ 'Recurso Embalagem Mapa', .T. }, ; //X3_DESCRIC
	{ 'Recurso Embalaje Mapa', .T. }, ; //X3_DESCSPA
	{ 'Map Package Resource', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '59', .T. }, ; //X3_ORDEM
	{ 'D12_ENDCON', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'End. Conf.', .T. }, ; //X3_TITULO
	{ 'Dir. Ver.', .T. }, ; //X3_TITSPA
	{ 'Check Addres', .T. }, ; //X3_TITENG
	{ 'Endereço Conferencia Mapa', .T. }, ; //X3_DESCRIC
	{ 'Direcc. Verificacion Mapa', .T. }, ; //X3_DESCSPA
	{ 'Map Conference Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '60', .T. }, ; //X3_ORDEM
	{ 'D12_OCORRE', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 4	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Ocorrência', .T. }, ; //X3_TITULO
	{ 'Ocurrencia', .T. }, ; //X3_TITSPA
	{ 'Occurrence', .T. }, ; //X3_TITENG
	{ 'Ocorrência', .T. }, ; //X3_DESCRIC
	{ 'Ocurrencia', .T. }, ; //X3_DESCSPA
	{ 'Occurrence', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("DCM")'			, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '2', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '61', .T. }, ; //X3_ORDEM
	{ 'D12_DOCOR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 40, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Des. Ocorren', .T. }, ; //X3_TITULO
	{ 'Des. Ocorren', .T. }, ; //X3_TITSPA
	{ 'Des. Ocorren', .T. }, ; //X3_TITENG
	{ 'Descrição da Ocorrência', .T. }, ; //X3_DESCRIC
	{ 'Descrição da Ocorrencia', .T. }, ; //X3_DESCSPA
	{ 'Descrição da Ocorrencia', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Posicione("DCM",1,xFilial("DCM")+D12_OCORRE,"DCM->DCM_DESCRI")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("DCM",1,xFilial("DCM")+D12_OCORRE,"DCM->DCM_DESCRI")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '62', .T. }, ; //X3_ORDEM
	{ 'D12_QTDERR', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtde Erro', .T. }, ; //X3_TITULO
	{ 'Ctd Error', .T. }, ; //X3_TITSPA
	{ 'Error Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade de erros', .T. }, ; //X3_DESCRIC
	{ 'Cantidad de errores', .T. }, ; //X3_DESCSPA
	{ 'Error Quantity', .T. }, ; //X3_DESCENG
	{ '@E 9,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '63', .T. }, ; //X3_ORDEM
	{ 'D12_IDOPER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id Operação', .T. }, ; //X3_TITULO
	{ 'Id Operación', .T. }, ; //X3_TITSPA
	{ 'Oper Id', .T. }, ; //X3_TITENG
	{ 'Id Operação', .T. }, ; //X3_DESCRIC
	{ 'Id Operación', .T. }, ; //X3_DESCSPA
	{ 'Operation Id', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '64', .T. }, ; //X3_ORDEM
	{ 'D12_SEQCAR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Seq. Carga', .T. }, ; //X3_TITULO
	{ 'Sec. Carga', .T. }, ; //X3_TITSPA
	{ 'Load Seq', .T. }, ; //X3_TITENG
	{ 'Seq. Carga', .T. }, ; //X3_DESCRIC
	{ 'Sec. Carga', .T. }, ; //X3_DESCSPA
	{ 'Load Sequence', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '65', .T. }, ; //X3_ORDEM
	{ 'D12_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prd. Origem', .T. }, ; //X3_TITULO
	{ 'Prd Origen', .T. }, ; //X3_TITSPA
	{ 'Prd Origin', .T. }, ; //X3_TITENG
	{ 'Produto Origem', .T. }, ; //X3_DESCRIC
	{ 'Producto Origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '2', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '66', .T. }, ; //X3_ORDEM
	{ 'D12_SEQUEN', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sequen', .T. }, ; //X3_TITULO
	{ 'Secuen', .T. }, ; //X3_TITSPA
	{ 'Seq', .T. }, ; //X3_TITENG
	{ 'Sequen', .T. }, ; //X3_DESCRIC
	{ 'Secuencia', .T. }, ; //X3_DESCSPA
	{ 'Sequence', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '2', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '67', .T. }, ; //X3_ORDEM
	{ 'D12_LIBPED', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lib. Pedido', .T. }, ; //X3_TITULO
	{ 'Lib. Pedido', .T. }, ; //X3_TITSPA
	{ 'Ord. Release', .T. }, ; //X3_TITENG
	{ 'Liberação de Pedido', .T. }, ; //X3_DESCRIC
	{ 'Liberación de Pedido', .T. }, ; //X3_DESCSPA
	{ 'Order Release', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("123456")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .F. }, ; //X3_CBOX
	{ '', .F. }, ; //X3_CBOXSPA
	{ '', .F. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ '', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '68', .T. }, ; //X3_ORDEM
	{ 'D12_RADIOF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Radio Freq. ', .T. }, ; //X3_TITULO
	{ 'Radio Frec. ', .T. }, ; //X3_TITSPA
	{ 'Radio Freq. ', .T. }, ; //X3_TITENG
	{ 'Aciona Rádio Frequência  ', .T. }, ; //X3_DESCRIC
	{ 'Acciona Radio Frecuencia ', .T. }, ; //X3_DESCSPA
	{ 'Activate Radiofrequency  ', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Nao', .F. }, ; //X3_CBOX
	{ '1=Si;2=No', .F. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .F. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ '', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '69', .T. }, ; //X3_ORDEM
	{ 'D12_MNTVOL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Mnt. Volume', .T. }, ; //X3_TITULO
	{ 'Mnt. Volume', .T. }, ; //X3_TITSPA
	{ 'Vol Amnt', .T. }, ; //X3_TITENG
	{ 'Mnt. Volume', .T. }, ; //X3_DESCRIC
	{ 'Mnt. Volumen', .T. }, ; //X3_DESCSPA
	{ 'Volume Amount', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("012")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"0"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '0=Nao Utiliza;1=Durante a Separacao;3=Posterior a Separacao', .T. }, ; //X3_CBOX
	{ '0=No Utiliza;1=Durante Separación;3=Posterior a Separación', .T. }, ; //X3_CBOXSPA
	{ '0=Not Use;1=During Separation;3=Later to Separation', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '"2"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '71', .T. }, ; //X3_ORDEM
	{ 'D12_ORDMOV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Ordem Mov.', .T. }, ; //X3_TITULO
	{ 'Orden Mov.', .T. }, ; //X3_TITSPA
	{ 'Movem Order', .T. }, ; //X3_TITENG
	{ 'Ordem da Movimentacao', .T. }, ; //X3_DESCRIC
	{ 'Orden del movimiento', .T. }, ; //X3_DESCSPA
	{ 'Movement Order', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("123")'			, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"1"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Primeira Atividade;2=Atividade Intermediaria;3=Ultima Atividade', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '2', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '72', .T. }, ; //X3_ORDEM
	{ 'D12_ATUEST', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Atualiz. Est', .T. }, ; //X3_TITULO
	{ 'Actualiz Sto', .T. }, ; //X3_TITSPA
	{ 'Updt Stock', .T. }, ; //X3_TITENG
	{ 'Atualiza Estoque', .T. }, ; //X3_DESCRIC
	{ 'Actualiza stock', .T. }, ; //X3_DESCSPA
	{ 'Update Stock', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"2"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '2', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '73', .T. }, ; //X3_ORDEM
	{ 'D12_STENDO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'St. End. Ori', .T. }, ; //X3_TITULO
	{ 'St. dir. Ori', .T. }, ; //X3_TITSPA
	{ 'Orig Add St', .T. }, ; //X3_TITENG
	{ 'Status endereco origem', .T. }, ; //X3_DESCRIC
	{ 'Estatus Dirección Origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Address Status', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("123456")'		, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Posicione("SBE",1,xFilial("SBE")+D12->(D12_LOCORI+D12_ENDORI) ,"BE_STATUS")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Desocupado;2=Ocupado;3=Bloqueado;4=Bloqueio Entrada;5=Bloqueio Saida;6=Bloqueio Inventario', .T. }, ; //X3_CBOX
	{ '1=Desocupado;2=Ocupado;3=Bloqueado;4=Bloqueio Entrada;5=Bloqueo Salida;6=Bloqueo Inventario', .T. }, ; //X3_CBOXSPA
	{ '1=Free;2=Occupied;3=Blocked;4=Blocked Entry;5=Blocked Exit;6=Blocked Inventory', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'TmsRetCbx("BE_STATUS",,"SBE",1,xFilial("SBE")+D12->(D12_LOCORI+D12_ENDORI))', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '74', .T. }, ; //X3_ORDEM
	{ 'D12_STENDD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'St. End. Des', .T. }, ; //X3_TITULO
	{ 'St. dir. Des', .T. }, ; //X3_TITSPA
	{ 'Dest Add St', .T. }, ; //X3_TITENG
	{ 'Status endereço destino', .T. }, ; //X3_DESCRIC
	{ 'Estatus Dirección Destino', .T. }, ; //X3_DESCSPA
	{ 'Destination Address Stat', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("123456")'		, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Posicione("SBE",1,xFilial("SBE")+D12->(D12_LOCDES+D12_ENDDES) ,"BE_STATUS")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Desocupado;2=Ocupado;3=Bloqueado;4=Bloqueio Entrada;5=Bloqueio Saida;6=Bloqueio Inventario', .T. }, ; //X3_CBOX
	{ '1=Desocupado;2=Ocupado;3=Bloqueado;4=Bloqueio Entrada;5=Bloqueo Salida;6=Bloqueo Inventario', .T. }, ; //X3_CBOXSPA
	{ '1=Free;2=Occupied;3=Blocked;4=Blocked Entry;5=Blocked Exit;6=Blocked Inventory', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'TmsRetCbx("BE_STATUS",,"SBE",1,xFilial("SBE")+D12->(D12_LOCDES+D12_ENDDES))', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '75', .T. }, ; //X3_ORDEM
	{ 'D12_CODREC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod. Receb.', .T. }, ; //X3_TITULO
	{ 'Cód. Recep', .T. }, ; //X3_TITSPA
	{ 'Receipt Cd', .T. }, ; //X3_TITENG
	{ 'Cod. Receb.', .T. }, ; //X3_DESCRIC
	{ 'Cód. Recep.', .T. }, ; //X3_DESCSPA
	{ 'Receipt Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '76', .T. }, ; //X3_ORDEM
	{ 'D12_AGLUTI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Aglutinado', .T. }, ; //X3_TITULO
	{ 'Agrupado', .T. }, ; //X3_TITSPA
	{ 'Grouped', .T. }, ; //X3_TITENG
	{ 'Aglutinado', .T. }, ; //X3_DESCRIC
	{ 'Agrupado', .T. }, ; //X3_DESCSPA
	{ 'Grouped', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '"1"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '77', .T. }, ; //X3_ORDEM
	{ 'D12_DISSEP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dis Sep', .T. }, ; //X3_TITULO
	{ 'Dis Sep', .T. }, ; //X3_TITSPA
	{ 'Dis Seq', .T. }, ; //X3_TITENG
	{ 'Dis Sep', .T. }, ; //X3_DESCRIC
	{ 'Dis Sep', .T. }, ; //X3_DESCSPA
	{ 'Dis Seq', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"2"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '"2"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '81', .T. }, ; //X3_ORDEM
	{ 'D12_LOG', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Gerou Log?', .T. }, ; //X3_TITULO
	{ 'Generó Log', .T. }, ; //X3_TITSPA
	{ 'Gen Log?', .T. }, ; //X3_TITENG
	{ 'Gerou Log?', .T. }, ; //X3_DESCRIC
	{ 'Generó Log', .T. }, ; //X3_DESCSPA
	{ 'Generate Log?', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"2"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '82', .T. }, ; //X3_ORDEM
	{ 'D12_BXESTO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Bx. Est. Req.', .T. }, ; //X3_TITULO
	{ 'Bj Stck Req', .T. }, ; //X3_TITSPA
	{ 'Req Stock Is', .T. }, ; //X3_TITENG
	{ 'Baixa Estoque Requisição?', .T. }, ; //X3_DESCRIC
	{ 'Baja Stock Requisición', .T. }, ; //X3_DESCSPA
	{ 'Request Stock Issue?', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela D13
//
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D13_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial', .T. }, ; //X3_DESCRIC
	{ 'Sucursal', .T. }, ; //X3_DESCSPA
	{ 'Branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D13_LOCAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazém', .T. }, ; //X3_TITULO
	{ 'Almacen', .T. }, ; //X3_TITSPA
	{ 'Warehouse', .T. }, ; //X3_TITENG
	{ 'Armazém', .T. }, ; //X3_DESCRIC
	{ 'Almacen', .T. }, ; //X3_DESCSPA
	{ 'Warehouse', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("NNR")' , .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D13_ENDER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Endereço', .T. }, ; //X3_TITULO
	{ 'Direccion', .T. }, ; //X3_TITSPA
	{ 'Address', .T. }, ; //X3_TITENG
	{ 'Endereço', .T. }, ; //X3_DESCRIC
	{ 'Direccion', .T. }, ; //X3_DESCSPA
	{ 'Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("SBE",M->D13_LOCAL+M->D13_ENDER)' , .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D13_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Produto', .T. }, ; //X3_DESCRIC
	{ 'Producto', .T. }, ; //X3_DESCSPA
	{ 'Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SB1")' , .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D13_LOTECT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Lote', .T. }, ; //X3_TITSPA
	{ 'Store', .T. }, ; //X3_TITENG
	{ 'Lote', .T. }, ; //X3_DESCRIC
	{ 'Lote', .T. }, ; //X3_DESCSPA
	{ 'Lot', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '068', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D13_NUMLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sub-Lote', .T. }, ; //X3_TITULO
	{ 'SubLote', .T. }, ; //X3_TITSPA
	{ 'Sub-Lot', .T. }, ; //X3_TITENG
	{ 'Sub-Lote', .T. }, ; //X3_DESCRIC
	{ 'SubLote', .T. }, ; //X3_DESCSPA
	{ 'Sub-Lot', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D13_NUMSER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Num de Série', .T. }, ; //X3_TITULO
	{ 'Num de Serie', .T. }, ; //X3_TITSPA
	{ 'Series Num', .T. }, ; //X3_TITENG
	{ 'Num de Série do Produto', .T. }, ; //X3_DESCRIC
	{ 'Num de Serie del Producto', .T. }, ; //X3_DESCSPA
	{ 'Product Sereial Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D13_DOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Documento', .T. }, ; //X3_TITULO
	{ 'Documento', .T. }, ; //X3_TITSPA
	{ 'Document', .T. }, ; //X3_TITENG
	{ 'Documento', .T. }, ; //X3_DESCRIC
	{ 'Documento', .T. }, ; //X3_DESCSPA
	{ 'Document', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '018', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D13_SDOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Série Docto', .T. }, ; //X3_TITULO
	{ 'Serie Docto', .T. }, ; //X3_TITSPA
	{ 'Doc Series', .T. }, ; //X3_TITENG
	{ 'Série Documento', .T. }, ; //X3_DESCRIC
	{ 'Serie Documento', .T. }, ; //X3_DESCSPA
	{ 'Document Series', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D13_CLIFOR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod Cli/Forn', .T. }, ; //X3_TITULO
	{ 'Cod Cli/Prov', .T. }, ; //X3_TITSPA
	{ 'Cus/Supp Cod', .T. }, ; //X3_TITENG
	{ 'Código Cliente/Fornecedor', .T. }, ; //X3_DESCRIC
	{ 'Codigo Cliente/Proveedor', .T. }, ; //X3_DESCSPA
	{ 'Customer/Supplier Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '001', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'D13_LOJA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Loja', .T. }, ; //X3_TITULO
	{ 'Tienda', .T. }, ; //X3_TITSPA
	{ 'Store', .T. }, ; //X3_TITENG
	{ 'Loja', .T. }, ; //X3_DESCRIC
	{ 'Tienda', .T. }, ; //X3_DESCSPA
	{ 'Store', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '002', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D13_TM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'TP Movimento', .T. }, ; //X3_TITULO
	{ 'TP Movimient', .T. }, ; //X3_TITSPA
	{ 'TP Transct', .T. }, ; //X3_TITENG
	{ 'Tipo de Movimento', .T. }, ; //X3_DESCRIC
	{ 'Tipo de Movimiento', .T. }, ; //X3_DESCSPA
	{ 'Transaction Type', .T. }, ; //X3_DESCENG
	{ '@9', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'D13_QTDEST', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Mov Est', .T. }, ; //X3_TITULO
	{ 'Ct Mov Stock', .T. }, ; //X3_TITSPA
	{ 'Qty Stk Mov', .T. }, ; //X3_TITENG
	{ 'Quantidade Movto Estoque', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Movto Stock', .T. }, ; //X3_DESCSPA
	{ 'Qty Transaction Stock', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(159) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'D13_QTDES2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Mov Est 2', .T. }, ; //X3_TITULO
	{ 'Ct Mov Sto 2', .T. }, ; //X3_TITSPA
	{ 'Qty Stk Mov2', .T. }, ; //X3_TITENG
	{ 'Qt Movto Estoque 2UM', .T. }, ; //X3_DESCRIC
	{ 'Ct Movto Stock 2UM', .T. }, ; //X3_DESCSPA
	{ 'Qty Trans Stock 2UM', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'D13_DTESTO', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Data Estoque', .T. }, ; //X3_TITULO
	{ 'Fecha Stock', .T. }, ; //X3_TITSPA
	{ 'Stock Date', .T. }, ; //X3_TITENG
	{ 'Data Estoque', .T. }, ; //X3_DESCRIC
	{ 'Fecha Stock', .T. }, ; //X3_DESCSPA
	{ 'Stock Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '16', .T. }, ; //X3_ORDEM
	{ 'D13_HRESTO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hr Mov Est', .T. }, ; //X3_TITULO
	{ 'Hr Mov Stock', .T. }, ; //X3_TITSPA
	{ 'Stk Trans Tm', .T. }, ; //X3_TITENG
	{ 'Hora Movto Estoque', .T. }, ; //X3_DESCRIC
	{ 'Hora Movto Stock', .T. }, ; //X3_DESCSPA
	{ 'Stock Movemtn Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '17', .T. }, ; //X3_ORDEM
	{ 'D13_ORIGEM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Origem Movto', .T. }, ; //X3_TITULO
	{ 'Origen Movto', .T. }, ; //X3_TITSPA
	{ 'Trans Origin', .T. }, ; //X3_TITENG
	{ 'Origem Movimento', .T. }, ; //X3_DESCRIC
	{ 'Origen Movimiento', .T. }, ; //X3_DESCSPA
	{ 'Transaction Origin', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '18', .T. }, ; //X3_ORDEM
	{ 'D13_IDDCF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id DCF', .T. }, ; //X3_TITULO
	{ 'Id DCF', .T. }, ; //X3_TITSPA
	{ 'Id DCF', .T. }, ; //X3_TITENG
	{ 'Identificador DCF', .T. }, ; //X3_DESCRIC
	{ 'Identificador DCF', .T. }, ; //X3_DESCSPA
	{ 'DCF Idenfier', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '19', .T. }, ; //X3_ORDEM
	{ 'D13_IDMOV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id Movto', .T. }, ; //X3_TITULO
	{ 'Id Movto', .T. }, ; //X3_TITSPA
	{ 'Id Trans', .T. }, ; //X3_TITENG
	{ 'Identificador Movimento', .T. }, ; //X3_DESCRIC
	{ 'Identificador Movimiento', .T. }, ; //X3_DESCSPA
	{ 'Movement Identifier', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '20', .T. }, ; //X3_ORDEM
	{ 'D13_NUMSEQ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sequencial', .T. }, ; //X3_TITULO
	{ 'Secuencial', .T. }, ; //X3_TITSPA
	{ 'Sequential', .T. }, ; //X3_TITENG
	{ 'Número Sequencial', .T. }, ; //X3_DESCRIC
	{ 'Numero Secuencial', .T. }, ; //X3_DESCSPA
	{ 'Sequential Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '21', .T. }, ; //X3_ORDEM
	{ 'D13_SERIE', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id Controle', .T. }, ; //X3_TITULO
	{ 'Id Control', .T. }, ; //X3_TITSPA
	{ 'Control ID', .T. }, ; //X3_TITENG
	{ 'Id Controle Série', .T. }, ; //X3_DESCRIC
	{ 'Id Control Serie', .T. }, ; //X3_DESCSPA
	{ 'Control ID Series', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '22', .T. }, ; //X3_ORDEM
	{ 'D13_IDOPER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id Opera', .T. }, ; //X3_TITULO
	{ 'Id Opera', .T. }, ; //X3_TITSPA
	{ 'Oper Id', .T. }, ; //X3_TITENG
	{ 'Id Opera', .T. }, ; //X3_DESCRIC
	{ 'Id Opera', .T. }, ; //X3_DESCSPA
	{ 'Oper Id', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D13', .T. }, ; //X3_ARQUIVO
	{ '23', .T. }, ; //X3_ORDEM
	{ 'D13_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prod. Ori', .T. }, ; //X3_TITULO
	{ 'Prod. Ori', .T. }, ; //X3_TITSPA
	{ 'Orig Prod', .T. }, ; //X3_TITENG
	{ 'Prod. Ori', .T. }, ; //X3_DESCRIC
	{ 'Prod. Ori', .T. }, ; //X3_DESCSPA
	{ 'Orig Prod', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SB1")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D14
//
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D14_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial', .T. }, ; //X3_DESCRIC
	{ 'Sucursal', .T. }, ; //X3_DESCSPA
	{ 'Branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D14_LOCAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazém', .T. }, ; //X3_TITULO
	{ 'Almacen', .T. }, ; //X3_TITSPA
	{ 'Warehouse', .T. }, ; //X3_TITENG
	{ 'Armazém', .T. }, ; //X3_DESCRIC
	{ 'Almacen', .T. }, ; //X3_DESCSPA
	{ 'Warehouse', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("NNR")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D14_ENDER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Endereço', .T. }, ; //X3_TITULO
	{ 'Direccion', .T. }, ; //X3_TITSPA
	{ 'Address', .T. }, ; //X3_TITENG
	{ 'Endereço', .T. }, ; //X3_DESCRIC
	{ 'Direccion', .T. }, ; //X3_DESCSPA
	{ 'Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("SBE",M->D14_LOCAL+M->D14_ENDER)'		, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D14_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Produto', .T. }, ; //X3_DESCRIC
	{ 'Producto', .T. }, ; //X3_DESCSPA
	{ 'Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SB1")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D14_LOTECT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Lote', .T. }, ; //X3_TITSPA
	{ 'Lot', .T. }, ; //X3_TITENG
	{ 'Lote', .T. }, ; //X3_DESCRIC
	{ 'Lote', .T. }, ; //X3_DESCSPA
	{ 'Lot', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '068', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D14_NUMLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sub-Lote', .T. }, ; //X3_TITULO
	{ 'SubLote', .T. }, ; //X3_TITSPA
	{ 'Sub-Lot', .T. }, ; //X3_TITENG
	{ 'Sub-Lote', .T. }, ; //X3_DESCRIC
	{ 'SubLote', .T. }, ; //X3_DESCSPA
	{ 'Sub-Lot', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D14_DTVALD', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt Validade', .T. }, ; //X3_TITULO
	{ 'Fch Validad', .T. }, ; //X3_TITSPA
	{ 'Valid Dt', .T. }, ; //X3_TITENG
	{ 'Data Validade', .T. }, ; //X3_DESCRIC
	{ 'Fecha Validad', .T. }, ; //X3_DESCSPA
	{ 'Validity Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D14_DTFABR', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt Fabric', .T. }, ; //X3_TITULO
	{ 'Fch Fabric', .T. }, ; //X3_TITSPA
	{ 'Manuf Dt', .T. }, ; //X3_TITENG
	{ 'Data Fabricação', .T. }, ; //X3_DESCRIC
	{ 'Fecha Fabricacion', .T. }, ; //X3_DESCSPA
	{ 'Manufacture date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D14_NUMSER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Num de Série', .T. }, ; //X3_TITULO
	{ 'Num de Serie', .T. }, ; //X3_TITSPA
	{ 'Series Numb', .T. }, ; //X3_TITENG
	{ 'Num de Série do Produto', .T. }, ; //X3_DESCRIC
	{ 'Num de Serie del Producto', .T. }, ; //X3_DESCSPA
	{ 'Product Series Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D14_ESTFIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Estrutura', .T. }, ; //X3_TITULO
	{ 'Estructura', .T. }, ; //X3_TITSPA
	{ 'Structure', .T. }, ; //X3_TITENG
	{ 'Código Estrutura Física', .T. }, ; //X3_DESCRIC
	{ 'Codigo Estructura Fisica', .T. }, ; //X3_DESCSPA
	{ 'Physical Structure Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("DC8")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'DC8', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'D14_PRIOR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prioridade', .T. }, ; //X3_TITULO
	{ 'Prioridad', .T. }, ; //X3_TITSPA
	{ 'Priority', .T. }, ; //X3_TITENG
	{ 'Prioridade do Endereço', .T. }, ; //X3_DESCRIC
	{ 'Prioridad de Direccion', .T. }, ; //X3_DESCSPA
	{ 'Address Priority', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D14_QTDEST', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Estoque', .T. }, ; //X3_TITULO
	{ 'Ct Stock', .T. }, ; //X3_TITSPA
	{ 'Qty Stock', .T. }, ; //X3_TITENG
	{ 'Quantidade Estoque', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Stock', .T. }, ; //X3_DESCSPA
	{ 'Quantity Stock', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(159) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'D14_QTDES2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Est 2UM', .T. }, ; //X3_TITULO
	{ 'Ct Res 2UM', .T. }, ; //X3_TITSPA
	{ 'Qt St 2UM', .T. }, ; //X3_TITENG
	{ 'Qt Estoque 2 UM', .T. }, ; //X3_DESCRIC
	{ 'Ct Stock 2 UM', .T. }, ; //X3_DESCSPA
	{ 'Quantity Stock 2UM', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'D14_QTDEPR', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Ent Prev', .T. }, ; //X3_TITULO
	{ 'Ct Ent Prev', .T. }, ; //X3_TITSPA
	{ 'Qt In Forec', .T. }, ; //X3_TITENG
	{ 'Quantidade Ent. Prevista', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Ent. Prevista', .T. }, ; //X3_DESCSPA
	{ 'Qty In Expected', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'D14_QTDEP2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt En Pr 2UM', .T. }, ; //X3_TITULO
	{ 'Ct En Pr 2UM', .T. }, ; //X3_TITSPA
	{ 'Qt In Fc 2U', .T. }, ; //X3_TITENG
	{ 'Quantidade Ent. Prev. 2UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Ent. Prev. 2UM', .T. }, ; //X3_DESCSPA
	{ 'Qty In Exp. 2UM', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '16', .T. }, ; //X3_ORDEM
	{ 'D14_QTDSPR', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Sai Prev', .T. }, ; //X3_TITULO
	{ 'Ct Sal Prev', .T. }, ; //X3_TITSPA
	{ 'Qt Out Forec', .T. }, ; //X3_TITENG
	{ 'Quantidade Saída Prevista', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Salida Prevista', .T. }, ; //X3_DESCSPA
	{ 'Qty Out Expected', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '17', .T. }, ; //X3_ORDEM
	{ 'D14_QTDSP2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Sa Pr 2UM', .T. }, ; //X3_TITULO
	{ 'Ct Sa Pr 2UM', .T. }, ; //X3_TITSPA
	{ 'Qt OutPr 2UM', .T. }, ; //X3_TITENG
	{ 'Quantidade Saída Prev 2UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Salida Prev 2UM', .T. }, ; //X3_DESCSPA
	{ 'Qty out Expect 2UM', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '18', .T. }, ; //X3_ORDEM
	{ 'D14_QTDEMP', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Empenho', .T. }, ; //X3_TITULO
	{ 'Ct Reserva', .T. }, ; //X3_TITSPA
	{ 'Qty Alloc', .T. }, ; //X3_TITENG
	{ 'Quantidade Empenho', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Reserva', .T. }, ; //X3_DESCSPA
	{ 'Quantity Allocation', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '19', .T. }, ; //X3_ORDEM
	{ 'D14_QTDEM2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Emp 2UM', .T. }, ; //X3_TITULO
	{ 'Ct Res 2UM', .T. }, ; //X3_TITSPA
	{ 'Qt Alloc 2UM', .T. }, ; //X3_TITENG
	{ 'Quantidade Empenho 2UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Reserva 2UM', .T. }, ; //X3_DESCSPA
	{ 'Quantity Allocation 2UM', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '20', .T. }, ; //X3_ORDEM
	{ 'D14_QTDBLQ', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Bloqueada', .T. }, ; //X3_TITULO
	{ 'Ct Bloqueada', .T. }, ; //X3_TITSPA
	{ 'Qt Blocked', .T. }, ; //X3_TITENG
	{ 'Quantidade Bloqueada', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Bloqueada', .T. }, ; //X3_DESCSPA
	{ 'Blocked Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '21', .T. }, ; //X3_ORDEM
	{ 'D14_QTDBL2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Bloq 2UM', .T. }, ; //X3_TITULO
	{ 'Ct Bloq 2UM', .T. }, ; //X3_TITSPA
	{ 'Qt Block 2UM', .T. }, ; //X3_TITENG
	{ 'Quantidade Bloqueada 2UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Bloqueada 2UM', .T. }, ; //X3_DESCSPA
	{ 'Blocked Qty 2UM', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '22', .T. }, ; //X3_ORDEM
	{ 'D14_CODVOL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod Volume', .T. }, ; //X3_TITULO
	{ 'Cod Volumen', .T. }, ; //X3_TITSPA
	{ 'Volume Code', .T. }, ; //X3_TITENG
	{ 'Código do Volume', .T. }, ; //X3_DESCRIC
	{ 'Codigo del Volumen', .T. }, ; //X3_DESCSPA
	{ 'Volume Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '23', .T. }, ; //X3_ORDEM
	{ 'D14_IDVOLU', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id Volume', .T. }, ; //X3_TITULO
	{ 'Id Volumen', .T. }, ; //X3_TITSPA
	{ 'Volume ID', .T. }, ; //X3_TITENG
	{ 'Identificador Volume', .T. }, ; //X3_DESCRIC
	{ 'Identificador Volumen', .T. }, ; //X3_DESCSPA
	{ 'Volume Identif', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '24', .T. }, ; //X3_ORDEM
	{ 'D14_IDUNIT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id Unitiz', .T. }, ; //X3_TITULO
	{ 'Id Unitiz', .T. }, ; //X3_TITSPA
	{ 'Unit Id', .T. }, ; //X3_TITENG
	{ 'Identificador Unitizador', .T. }, ; //X3_DESCRIC
	{ 'Identificador Unitizador', .T. }, ; //X3_DESCSPA
	{ 'Unitizer Identif', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '25', .T. }, ; //X3_ORDEM
	{ 'D14_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prd Origem', .T. }, ; //X3_TITULO
	{ 'Prd Origen', .T. }, ; //X3_TITSPA
	{ 'Prd Origin', .T. }, ; //X3_TITENG
	{ 'Produto Origem', .T. }, ; //X3_DESCRIC
	{ 'Producto Origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SB1")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '26', .T. }, ; //X3_ORDEM
	{ 'D14_OK', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Ok', .T. }, ; //X3_TITULO
	{ 'Ok', .T. }, ; //X3_TITSPA
	{ 'Ok', .T. }, ; //X3_TITENG
	{ 'Ok', .T. }, ; //X3_DESCRIC
	{ 'Ok', .T. }, ; //X3_DESCSPA
	{ 'Ok', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '27', .T. }, ; //X3_ORDEM
	{ 'D14_QTDPEM', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Emp Prev.', .T. }, ; //X3_TITULO
	{ 'Ct Resv Prev', .T. }, ; //X3_TITSPA
	{ 'Estim Qt All', .T. }, ; //X3_TITENG
	{ 'Qtde Empenho Prevista', .T. }, ; //X3_DESCRIC
	{ 'Ctd Reserva Prevista', .T. }, ; //X3_DESCSPA
	{ 'Estim Allocation Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '28', .T. }, ; //X3_ORDEM
	{ 'D14_QTDPE2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Emp 2UM', .T. }, ; //X3_TITULO
	{ 'Ct Res 2UM', .T. }, ; //X3_TITSPA
	{ 'Qt Alloc 2UM', .T. }, ; //X3_TITENG
	{ 'Qtd Empenho Previsto 2UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Reserva 2UM', .T. }, ; //X3_DESCSPA
	{ 'Quantity Allocation 2UM', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME]
aAdd( aSX3, { ;
	{ 'D14', .T. }, ; //X3_ARQUIVO
	{ '29', .T. }, ; //X3_ORDEM
	{ 'D14_STENDD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'St. End. Des', .T. }, ; //X3_TITULO
	{ 'St. Dir. Des', .T. }, ; //X3_TITSPA
	{ 'Dest Add St', .T. }, ; //X3_TITENG
	{ 'Status endereço destino', .T. }, ; //X3_DESCRIC
	{ 'Estatus Dirección Destino', .T. }, ; //X3_DESCSPA
	{ 'Dest Address Status', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("123456")'		, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Posicione("SBE",1,xFilial("SBE")+D14->(D14_LOCAL+D14_ENDER) ,"BE_STATUS")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Desocupado;2=Ocupado;3=Bloqueado;4=Bloqueio Entrada;5=Bloqueio Saida;6=Bloqueio Inventario', .T. }, ; //X3_CBOX
	{ '1=Desocupado;2=Ocupado;3=Bloqueado;4=Bloqueo Entrada;5=Bloqueo Salida;6=Bloqueo Inventario', .T. }, ; //X3_CBOXSPA
	{ '1=Free;2=Occupied;3=Blocked;4=Blocked Entry;5=Blocked Exit;6=Blocked Inventory', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'TmsRetCbx("BE_STATUS",,"SBE",1,xFilial("SBE")+D14->(D14_LOCAL+D14_ENDER))', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME	
//
// Campos Tabela D15
//
aAdd( aSX3, { ;
	{ 'D15', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D15_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial', .T. }, ; //X3_DESCRIC
	{ 'Sucursal', .T. }, ; //X3_DESCSPA
	{ 'Branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D15', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D15_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Codigo do produto', .T. }, ; //X3_DESCRIC
	{ 'Código del producto', .T. }, ; //X3_DESCSPA
	{ 'Product Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SB1")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(131) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'S', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'S', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D15', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D15_LOCAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazem', .T. }, ; //X3_TITULO
	{ 'Almacén', .T. }, ; //X3_TITSPA
	{ 'Warehouse', .T. }, ; //X3_TITENG
	{ 'Armazem do Produto', .T. }, ; //X3_DESCRIC
	{ 'Almacén del producto', .T. }, ; //X3_DESCSPA
	{ 'Product Warehouse', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("NNR")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(131) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D15', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D15_DATA', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Data Saldo', .T. }, ; //X3_TITULO
	{ 'Fch Saldo', .T. }, ; //X3_TITSPA
	{ 'Bal Date', .T. }, ; //X3_TITENG
	{ 'Data Saldo Inicial', .T. }, ; //X3_DESCRIC
	{ 'Fecha Saldo Inicial', .T. }, ; //X3_DESCSPA
	{ 'Start Balance Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(147) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D15', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D15_QINI', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 14, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd.Inic.Mes', .T. }, ; //X3_TITULO
	{ 'Ctd Inic Mes', .T. }, ; //X3_TITSPA
	{ 'Mth St Qty', .T. }, ; //X3_TITENG
	{ 'Qtde inicial no mes', .T. }, ; //X3_DESCRIC
	{ 'Cantidad inicial en el me', .T. }, ; //X3_DESCSPA
	{ 'Start Quantity in Month', .T. }, ; //X3_DESCENG
	{ '@E 9,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(154) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D15', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D15_QISEGU', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 14, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt.Ini.2a UM', .T. }, ; //X3_TITULO
	{ 'Ctd Ini 2aUM', .T. }, ; //X3_TITSPA
	{ 'St Qty 2UM', .T. }, ; //X3_TITENG
	{ 'Qtde inicial no mes 2a.UM', .T. }, ; //X3_DESCRIC
	{ 'Ctd inicial mes 2a UM', .T. }, ; //X3_DESCSPA
	{ 'Start Quantity in mth 2UM', .T. }, ; //X3_DESCENG
	{ '@E 9,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(154) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D15', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D15_LOTECT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Lote', .T. }, ; //X3_TITSPA
	{ 'Batch', .T. }, ; //X3_TITENG
	{ 'Lote', .T. }, ; //X3_DESCRIC
	{ 'Lote', .T. }, ; //X3_DESCSPA
	{ 'Batch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '068', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D15', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D15_NUMLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sub-Lote', .T. }, ; //X3_TITULO
	{ 'Sublote', .T. }, ; //X3_TITSPA
	{ 'Sub-Batch', .T. }, ; //X3_TITENG
	{ 'Sub-Lote', .T. }, ; //X3_DESCRIC
	{ 'Sublote', .T. }, ; //X3_DESCSPA
	{ 'Sub Batch', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D15', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D15_ENDER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Endereco', .T. }, ; //X3_TITULO
	{ 'Dirección', .T. }, ; //X3_TITSPA
	{ 'Address', .T. }, ; //X3_TITENG
	{ 'Endereco', .T. }, ; //X3_DESCRIC
	{ 'Dirección', .T. }, ; //X3_DESCSPA
	{ 'Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D15', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D15_NUMSER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Num de Serie', .T. }, ; //X3_TITULO
	{ 'Núm de serie', .T. }, ; //X3_TITSPA
	{ 'Series No.', .T. }, ; //X3_TITENG
	{ 'Num de Serie do Produto', .T. }, ; //X3_DESCRIC
	{ 'Núm de serie del producto', .T. }, ; //X3_DESCSPA
	{ 'Product Series Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D15', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'D15_PRIOR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prioridade', .T. }, ; //X3_TITULO
	{ 'Prioridad', .T. }, ; //X3_TITSPA
	{ 'Priority', .T. }, ; //X3_TITENG
	{ 'Prioridade do Endereco', .T. }, ; //X3_DESCRIC
	{ 'Prioridad de la dirección', .T. }, ; //X3_DESCSPA
	{ 'Address Priority', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(146) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D15', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D15_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prd. Origem', .T. }, ; //X3_TITULO
	{ 'Prd. Origen', .T. }, ; //X3_TITSPA
	{ 'Orig Prod', .T. }, ; //X3_TITENG
	{ 'Produto Origem', .T. }, ; //X3_DESCRIC
	{ 'Producto Origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(131) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DC6
//
aAdd( aSX3, { ;
	{ 'DC6', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'DC6_TPAGLU', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tipo de Agl.', .T. }, ; //X3_TITULO
	{ 'Tipo de Agru', .T. }, ; //X3_TITSPA
	{ 'Group. Type', .T. }, ; //X3_TITENG
	{ 'Tipo de Aglutinacao', .T. }, ; //X3_DESCRIC
	{ 'Tipo de Agrupacion', .T. }, ; //X3_DESCSPA
	{ 'Grouping Type', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("123456")'												, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ "'1'", .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Nao Aglutina;2=Documento;3=Cliente/Fornecedor;4=Carga;5=Carga/Cliente;6=Produto', .T. }, ; //X3_CBOX
	{ '1=No Agrupa;2=Documento;3=Cliente/Proveedor;4=Carga', .T. }, ; //X3_CBOXSPA
	{ '1=Do not group;2=Document;3=Customer/Supplier;4=Cargo', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC6', .T. }, ; //X3_ARQUIVO
	{ '16', .T. }, ; //X3_ORDEM
	{ 'DC6_PERMUL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Permit Mult', .T. }, ; //X3_TITULO
	{ 'Permite Mult', .T. }, ; //X3_TITSPA
	{ 'Allows Mult', .T. }, ; //X3_TITENG
	{ 'Permit Mult', .T. }, ; //X3_DESCRIC
	{ 'Permite mult', .T. }, ; //X3_DESCSPA
	{ 'Allows Mult', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"1"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '"1"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC6', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'DC6_DESTAR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 55, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Desc.Tarefa', .T. }, ; //X3_TITULO
	{ 'Desc.Tarea', .T. }, ; //X3_TITSPA
	{ 'Task Descr.', .T. }, ; //X3_TITENG
	{ 'Desc.Tarefa', .T. }, ; //X3_DESCRIC
	{ 'Descripcion de Tarea', .T. }, ; //X3_DESCSPA
	{ 'Task Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Iif(Inclui,"",Tabela("L2",DC6->DC6_TAREFA,.F.))', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(154) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Tabela("L2",DC6->DC6_TAREFA,.F.)', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DCF
//
aAdd( aSX3, { ;
	{ 'DCF', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'DCF_DESCR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 40, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Descrição', .T. }, ; //X3_TITULO
	{ 'Descripción', .T. }, ; //X3_TITSPA
	{ 'Description', .T. }, ; //X3_TITENG
	{ 'Descricao do produto', .T. }, ; //X3_DESCRIC
	{ 'Descripción del producto', .T. }, ; //X3_DESCSPA
	{ 'Product Description', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'POSICIONE("SB1",1,XFILIAL("SB1")+DCF->DCF_CODPRO,"B1_DESC")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'POSICIONE("SB1",1,XFILIAL("SB1")+DCF->DCF_CODPRO,"B1_DESC")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCF', .T. }, ; //X3_ARQUIVO
	{ '33', .T. }, ; //X3_ORDEM
	{ 'DCF_SEQUEN', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sequência', .T. }, ; //X3_TITULO
	{ 'Secuencia', .T. }, ; //X3_TITSPA
	{ 'Sequence', .T. }, ; //X3_TITENG
	{ 'Sequência', .T. }, ; //X3_DESCRIC
	{ 'Secuencia', .T. }, ; //X3_DESCSPA
	{ 'Sequence', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'S', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'S', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCF', .T. }, ; //X3_ARQUIVO
	{ '34', .T. }, ; //X3_ORDEM
	{ 'DCF_IDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id Origem', .T. }, ; //X3_TITULO
	{ 'Id Origen', .T. }, ; //X3_TITSPA
	{ 'Origin Id', .T. }, ; //X3_TITENG
	{ 'Id Origem', .T. }, ; //X3_DESCRIC
	{ 'Id Origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Id', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCF', .T. }, ; //X3_ARQUIVO
	{ '35', .T. }, ; //X3_ORDEM
	{ 'DCF_LOCDES', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Local Des', .T. }, ; //X3_TITULO
	{ 'Local Des', .T. }, ; //X3_TITSPA
	{ 'Dest Loc', .T. }, ; //X3_TITENG
	{ 'Local Des', .T. }, ; //X3_DESCRIC
	{ 'Local Des', .T. }, ; //X3_DESCSPA
	{ 'Destination Location', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCPO("NNR")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCF', .T. }, ; //X3_ARQUIVO
	{ '36', .T. }, ; //X3_ORDEM
	{ 'DCF_ENDDES', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Ender Des', .T. }, ; //X3_TITULO
	{ 'Ubic Des', .T. }, ; //X3_TITSPA
	{ 'Dest  Addres', .T. }, ; //X3_TITENG
	{ 'Ender Des', .T. }, ; //X3_DESCRIC
	{ 'Ubicac. Des', .T. }, ; //X3_DESCSPA
	{ 'Destination Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCF', .T. }, ; //X3_ARQUIVO
	{ '37', .T. }, ; //X3_ORDEM
	{ 'DCF_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prd. Ori.', .T. }, ; //X3_TITULO
	{ 'Prd. Ori.', .T. }, ; //X3_TITSPA
	{ 'Orig Prod', .T. }, ; //X3_TITENG
	{ 'Produto Origem', .T. }, ; //X3_DESCRIC
	{ 'Producto origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SB1")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '2', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCF', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'DCF_STSERV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Status Serv.', .T. }, ; //X3_TITULO
	{ 'Estatus Serv', .T. }, ; //X3_TITSPA
	{ 'Serv.Status', .T. }, ; //X3_TITENG
	{ 'Status do Serviço', .T. }, ; //X3_DESCRIC
	{ 'Estatus del Servicio', .T. }, ; //X3_DESCSPA
	{ 'Service Status', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("01234")'												, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"1"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(154) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '0=Estornado;1=Não Executado;2=Interrompido;3=Executado;4=Bloqueado', .T. }, ; //X3_CBOX
	{ '0=Revertido;1=No ejecutado;2=Interrumpido;3=Ejecutado;4=Bloqueado', .T. }, ; //X3_CBOXSPA
	{ '0=Reversed;1=Not Executed;2=Interrupted;3=Executed;4=Blocked', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCF', .T. }, ; //X3_ARQUIVO
	{ '38', .T. }, ; //X3_ORDEM
	{ 'DCF_CODREC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod. Receb.', .T. }, ; //X3_TITULO
	{ 'Cód. Recep.', .T. }, ; //X3_TITSPA
	{ 'Receb Cd', .T. }, ; //X3_TITENG
	{ 'Cod. Receb.', .T. }, ; //X3_DESCRIC
	{ 'Cód. Recep.', .T. }, ; //X3_DESCSPA
	{ 'Receipt Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCF', .T. }, ; //X3_ARQUIVO
	{ '42', .T. }, ; //X3_ORDEM
	{ 'DCF_DOCPEN', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Doc Pendente', .T. }, ; //X3_TITULO
	{ 'Doc Pendient', .T. }, ; //X3_TITSPA
	{ 'Pending Doc', .T. }, ; //X3_TITENG
	{ 'Documento Pendente', .T. }, ; //X3_DESCRIC
	{ 'Documento pendiente', .T. }, ; //X3_DESCSPA
	{ 'Pending Document', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela DCR
//
aAdd( aSX3, { ;
	{ 'DCR', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'DCR_IDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'ID Origem', .T. }, ; //X3_TITULO
	{ 'ID Origen', .T. }, ; //X3_TITSPA
	{ 'Origin ID', .T. }, ; //X3_TITENG
	{ 'ID movimento origem', .T. }, ; //X3_DESCRIC
	{ 'ID movimiento origen', .T. }, ; //X3_DESCSPA
	{ 'Origin movement ID', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(133) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCR', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'DCR_IDMOV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'ID movimento', .T. }, ; //X3_TITULO
	{ 'ID Movim.', .T. }, ; //X3_TITSPA
	{ 'Movement ID', .T. }, ; //X3_TITENG
	{ 'ID movimento SDB/D12', .T. }, ; //X3_DESCRIC
	{ 'ID movimiento SDB/D12', .T. }, ; //X3_DESCSPA
	{ 'SDB/D12 movement ID', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCR', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'DCR_IDOPER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'ID Operação', .T. }, ; //X3_TITULO
	{ 'ID Operacion', .T. }, ; //X3_TITSPA
	{ 'Operation ID', .T. }, ; //X3_TITENG
	{ 'ID Operação SDB/D12', .T. }, ; //X3_DESCRIC
	{ 'ID Operacion SDB/D12', .T. }, ; //X3_DESCSPA
	{ 'SDB/D12 Operation ID', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCR', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'DCR_SEQUEN', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sequen', .T. }, ; //X3_TITULO
	{ 'Secuen', .T. }, ; //X3_TITSPA
	{ 'Sequen', .T. }, ; //X3_TITENG
	{ 'Sequen', .T. }, ; //X3_DESCRIC
	{ 'Secuencia', .T. }, ; //X3_DESCSPA
	{ 'Sequence', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela SB5
//
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'H8', .T. }, ; //X3_ORDEM
	{ 'B5_CTRWMS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Ctr WMS', .T. }, ; //X3_TITULO
	{ 'Ctr WMS', .T. }, ; //X3_TITSPA
	{ 'Ctr WMS', .T. }, ; //X3_TITENG
	{ 'Controla WMS', .T. }, ; //X3_DESCRIC
	{ 'Controla WMS', .T. }, ; //X3_DESCSPA
	{ 'Control WMS', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"2"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'H9', .T. }, ; //X3_ORDEM
	{ 'B5_SERECD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Ser.En.Cross', .T. }, ; //X3_TITULO
	{ 'Ser.En.Cross', .T. }, ; //X3_TITSPA
	{ 'Ser.En.Cross', .T. }, ; //X3_TITENG
	{ 'Servico Entrada Cross-Doc', .T. }, ; //X3_DESCRIC
	{ 'Servico Entrada Cross-Doc', .T. }, ; //X3_DESCSPA
	{ 'Servico Entrada Cross-Doc', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('DC5' , M->B5_SERECD,1)"					, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'DC5', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'I0', .T. }, ; //X3_ORDEM
	{ 'B5_ENDECD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'End.En.Cross', .T. }, ; //X3_TITULO
	{ 'End.En.Cross', .T. }, ; //X3_TITSPA
	{ 'End.En.Cross', .T. }, ; //X3_TITENG
	{ 'Endereco Entrada Cross-Do', .T. }, ; //X3_DESCRIC
	{ 'Endereco Entrada Cross-Do', .T. }, ; //X3_DESCSPA
	{ 'Endereco Entrada Cross-Do', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('SBE' , M->B5_ENDECD,9)"					, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'I1', .T. }, ; //X3_ORDEM
	{ 'B5_SERSCD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Ser.Sai.Cross.', .T. }, ; //X3_TITULO
	{ 'Ser.Sai.Cross.', .T. }, ; //X3_TITSPA
	{ 'Ser.Sai.Cross.', .T. }, ; //X3_TITENG
	{ 'Servico Saida Cross-Docki', .T. }, ; //X3_DESCRIC
	{ 'Servico Saida Cross-Docki', .T. }, ; //X3_DESCSPA
	{ 'Servico Saida Cross-Docki', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('DC5' , M->B5_SERSCD,1)"					, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'DC5', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '012', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'I2', .T. }, ; //X3_ORDEM
	{ 'B5_ENDSCD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'End.Sai.Cros', .T. }, ; //X3_TITULO
	{ 'End.Sai.Cros', .T. }, ; //X3_TITSPA
	{ 'End.Sai.Cros', .T. }, ; //X3_TITENG
	{ 'Endereco Saida Cross-Dock', .T. }, ; //X3_DESCRIC
	{ 'Endereco Saida Cross-Dock', .T. }, ; //X3_DESCSPA
	{ 'Endereco Saida Cross-Dock', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('SBE' , M->B5_ENDSCD,9)"					, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'I3', .T. }, ; //X3_ORDEM
	{ 'B5_WMSEMB', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Utiliza Emb.', .T. }, ; //X3_TITULO
	{ 'Utiliza Emb.', .T. }, ; //X3_TITSPA
	{ 'Use Package', .T. }, ; //X3_TITENG
	{ 'Utiliza Embalagem', .T. }, ; //X3_DESCRIC
	{ 'Utiliza Embalaje', .T. }, ; //X3_DESCSPA
	{ 'Use Package', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"2"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si; 2=No;', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '"2"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ '52', .T. }, ; //X3_ORDEM
	{ 'B5_INTDI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Integ. DI', .T. }, ; //X3_TITULO
	{ 'Integ. DI', .T. }, ; //X3_TITSPA
	{ 'DI Integr.', .T. }, ; //X3_TITENG
	{ 'Integração DI', .T. }, ; //X3_DESCRIC
	{ 'Integracion DI', .T. }, ; //X3_DESCSPA
	{ 'DI Integration', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"2"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=SIM;2=NÃO', .T. }, ; //X3_CBOX
	{ '1=SI;2=NO', .T. }, ; //X3_CBOXSPA
	{ '1=YES;2=NO', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'C5', .T. }, ; //X3_ORDEM
	{ 'B5_TPESOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tipo de Serv', .T. }, ; //X3_TITULO
	{ 'Tipo Servic.', .T. }, ; //X3_TITSPA
	{ 'Serv Type', .T. }, ; //X3_TITENG
	{ 'Classif. Tipo Serviço', .T. }, ; //X3_DESCRIC
	{ 'Clasif. Tipo Servicio', .T. }, ; //X3_DESCSPA
	{ 'Service Type Class.', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('SX5' ,'DZ'+ M->B5_TPESOC)"				, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'DZ', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'C6', .T. }, ; //X3_ORDEM
	{ 'B5_MARGPRE', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ '% Margem Pre', .T. }, ; //X3_TITULO
	{ '% Ind.Pref.', .T. }, ; //X3_TITSPA
	{ '% Pre Mg', .T. }, ; //X3_TITENG
	{ '% Margem Preferência', .T. }, ; //X3_DESCRIC
	{ '% Indice preferencia', .T. }, ; //X3_DESCSPA
	{ '% Preference Margin', .T. }, ; //X3_DESCENG
	{ '@E 999.99', .T. }, ; //X3_PICTURE
	{ 'Positivo()'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'C9', .T. }, ; //X3_ORDEM
	{ 'B5_ENDSAI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'End.Saída', .T. }, ; //X3_TITULO
	{ 'Direc.Salida', .T. }, ; //X3_TITSPA
	{ 'Exit Address', .T. }, ; //X3_TITENG
	{ 'Endereço Saída', .T. }, ; //X3_DESCRIC
	{ 'Direccion Salida', .T. }, ; //X3_DESCSPA
	{ 'Exit Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('SBE' , M->B5_ENDSAI,9)"					, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'G1', .T. }, ; //X3_ORDEM
	{ 'B5_TPISERV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tipo Insumo', .T. }, ; //X3_TITULO
	{ 'Tipo insumo', .T. }, ; //X3_TITSPA
	{ 'Input Type', .T. }, ; //X3_TITENG
	{ 'Tipo de insumo p/ serviço', .T. }, ; //X3_DESCRIC
	{ 'Tipo de insumo p/ servic.', .T. }, ; //X3_DESCSPA
	{ 'Type of Input for Service', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ "Pertence('12345')"												, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ "'5'", .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Arma;2=Colete;3=Munições;4=Recursos Humanos;5=Outros', .T. }, ; //X3_CBOX
	{ '1=Arma;2=Chaleco;3=Municiones;4=Recursos Humanos;5=Otros', .T. }, ; //X3_CBOXSPA
	{ '1=Weapon;2=Vest;3=Ammunition;4=Human Resources;5=Others', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '9', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'G4', .T. }, ; //X3_ORDEM
	{ 'B5_SERVREQ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Serv.Requis', .T. }, ; //X3_TITULO
	{ 'Serv.Requis', .T. }, ; //X3_TITSPA
	{ 'Requis Serv', .T. }, ; //X3_TITENG
	{ 'Serviço de Requisição', .T. }, ; //X3_DESCRIC
	{ 'Servicio de Requisicion', .T. }, ; //X3_DESCSPA
	{ 'Requisition Service', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('DC5' , M->B5_SERVREQ,1)"								, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'DC5', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '012', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'G5', .T. }, ; //X3_ORDEM
	{ 'B5_ENDREQ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'End.Requis.', .T. }, ; //X3_TITULO
	{ 'Dir.Requis.', .T. }, ; //X3_TITSPA
	{ 'Requis Add', .T. }, ; //X3_TITENG
	{ 'Endereço Destino Requis.', .T. }, ; //X3_DESCRIC
	{ 'Direccion Destino Requis.', .T. }, ; //X3_DESCSPA
	{ 'Origin Address Requisit', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('SBE' , M->B5_ENDREQ, 9)"				, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'G6', .T. }, ; //X3_ORDEM
	{ 'B5_SERVDEV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Serv.Devoluc', .T. }, ; //X3_TITULO
	{ 'Serv.Devoluc', .T. }, ; //X3_TITSPA
	{ 'Return Serv', .T. }, ; //X3_TITENG
	{ 'Serviço de Devolução', .T. }, ; //X3_DESCRIC
	{ 'Servicio de Devolucion', .T. }, ; //X3_DESCSPA
	{ 'Return Service', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('DC5' , M->B5_SERVDEV,1)"								, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'DC5', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '012', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'G7', .T. }, ; //X3_ORDEM
	{ 'B5_ENDDEV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'End.Devoluc.', .T. }, ; //X3_TITULO
	{ 'Direc.Devol.', .T. }, ; //X3_TITSPA
	{ 'Return Add', .T. }, ; //X3_TITENG
	{ 'Endereço Origem Devolução', .T. }, ; //X3_DESCRIC
	{ 'Direccion Origen Devoluc', .T. }, ; //X3_DESCSPA
	{ 'Origin Address Return', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('SBE' , M->B5_ENDDEV, 9)"				, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'G8', .T. }, ; //X3_ORDEM
	{ 'B5_GSMI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Mat Implant?', .T. }, ; //X3_TITULO
	{ '¿Mat.Impl.', .T. }, ; //X3_TITSPA
	{ 'Addtn Mat', .T. }, ; //X3_TITENG
	{ 'Material Implantação?', .T. }, ; //X3_DESCRIC
	{ '¿Material implantacion?', .T. }, ; //X3_DESCSPA
	{ 'Addition Material', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "Pertence('12')"			, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '9', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'G9', .T. }, ; //X3_ORDEM
	{ 'B5_GSMC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Mat Consumo?', .T. }, ; //X3_TITULO
	{ '¿Mat.Cons.', .T. }, ; //X3_TITSPA
	{ 'Consumables', .T. }, ; //X3_TITENG
	{ 'Material de Consumo?', .T. }, ; //X3_DESCRIC
	{ '¿Material de consumo?', .T. }, ; //X3_DESCSPA
	{ 'Consumables', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '9', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'H0', .T. }, ; //X3_ORDEM
	{ 'B5_GSLE', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Loc. Equip?', .T. }, ; //X3_TITULO
	{ '¿Asig.Equip?', .T. }, ; //X3_TITSPA
	{ 'Equip Pl.', .T. }, ; //X3_TITENG
	{ 'Locação Equipamento?', .T. }, ; //X3_DESCRIC
	{ '¿Asigancion equipo?', .T. }, ; //X3_DESCSPA
	{ 'Equipment Rental', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '9', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'H1', .T. }, ; //X3_ORDEM
	{ 'B5_CDFATD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 5	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Família Tec.', .T. }, ; //X3_TITULO
	{ 'Familia tec.', .T. }, ; //X3_TITSPA
	{ 'Tech Family', .T. }, ; //X3_TITENG
	{ 'Familia Tecnica', .T. }, ; //X3_DESCRIC
	{ 'Familia tecnica', .T. }, ; //X3_DESCSPA
	{ 'Technical Family', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("CZL")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'CZL001', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'H2', .T. }, ; //X3_ORDEM
	{ 'B5_FORSER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Fórmula End.', .T. }, ; //X3_TITULO
	{ 'Form Envio', .T. }, ; //X3_TITSPA
	{ 'Formula Add', .T. }, ; //X3_TITENG
	{ 'Fórmula do Endereçamento', .T. }, ; //X3_DESCRIC
	{ 'Formula de envio', .T. }, ; //X3_DESCSPA
	{ 'Addressing Formula', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SM4")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SM4', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'H4', .T. }, ; //X3_ORDEM
	{ 'B5_TIPO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'TIpo', .T. }, ; //X3_TITULO
	{ 'Tipo', .T. }, ; //X3_TITSPA
	{ 'Type', .T. }, ; //X3_TITENG
	{ 'Tipo de Produto', .T. }, ; //X3_DESCRIC
	{ 'Tipo de Producto', .T. }, ; //X3_DESCSPA
	{ 'Product Type', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"1"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Material;2=Serviço', .T. }, ; //X3_CBOX
	{ '1=Material;2=Servicio', .T. }, ; //X3_CBOXSPA
	{ '1=Material;2=Service', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'H5', .T. }, ; //X3_ORDEM
	{ 'B5_DEC7174', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dec. 7174', .T. }, ; //X3_TITULO
	{ 'Dec. 7174', .T. }, ; //X3_TITSPA
	{ 'Decree 7174', .T. }, ; //X3_TITENG
	{ 'Decreto 7174', .T. }, ; //X3_DESCRIC
	{ 'Decreto 7174', .T. }, ; //X3_DESCSPA
	{ 'Decree 7174', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"2"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'H6', .T. }, ; //X3_ORDEM
	{ 'B5_ENVMKT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'ENVIA MKT', .T. }, ; //X3_TITULO
	{ 'ENVIA MKT', .T. }, ; //X3_TITSPA
	{ 'MKT SEND', .T. }, ; //X3_TITENG
	{ 'Envia MARKETPLACE', .T. }, ; //X3_DESCRIC
	{ 'Envia MARKETPLACE', .T. }, ; //X3_DESCSPA
	{ 'Delivers MARKETPLACE', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("012")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '"0"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '0=Não;1=Sim;2=Talvez', .T. }, ; //X3_CBOX
	{ '0=No;1=Si;2=Tal vez', .T. }, ; //X3_CBOXSPA
	{ '0=No;1=Yes;2=Maybe', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'G3', .T. }, ; //X3_ORDEM
	{ 'B5_ENDENT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'End.Entrada', .T. }, ; //X3_TITULO
	{ 'Direc.Entrad', .T. }, ; //X3_TITSPA
	{ 'Entry Addres', .T. }, ; //X3_TITENG
	{ 'Endereço Entrada', .T. }, ; //X3_DESCRIC
	{ 'Direccion Entrada', .T. }, ; //X3_DESCSPA
	{ 'Entry Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('SBE' , M->B5_ENDENT, 9)"				, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ '58', .T. }, ; //X3_ORDEM
	{ 'B5_NPULMAO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Pulmão', .T. }, ; //X3_TITULO
	{ 'Pulmon', .T. }, ; //X3_TITSPA
	{ 'Lung', .T. }, ; //X3_TITENG
	{ 'Utiliz estrut. Pulmao WMS', .T. }, ; //X3_DESCRIC
	{ 'Utiliz estru. Pulmon WMS', .T. }, ; //X3_DESCSPA
	{ 'Uses WMS Lung Structure', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '"1"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não;', .T. }, ; //X3_CBOX
	{ '1=Si;2=No;', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No;', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'K3', .T. }, ; //X3_ORDEM
	{ 'B5_SERVTDV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Serv.TrDev.', .T. }, ; //X3_TITULO
	{ 'Serv.TrDev.', .T. }, ; //X3_TITSPA
	{ 'Requis Serv', .T. }, ; //X3_TITENG
	{ 'Serviço de Tranf. Devolução', .T. }, ; //X3_DESCRIC
	{ 'Serviço de Tranf. Devolução', .T. }, ; //X3_DESCSPA
	{ 'Serviço de Tranf. Devolução', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('DC5' , M->B5_SERVTDV,1)"								, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'DC5', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '012', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME	
//
// Campos Tabela SD1
//
aAdd( aSX3, { ;
	{ 'SD1', .T. }, ; //X3_ARQUIVO
	{ 'O9', .T. }, ; //X3_ORDEM
	{ 'D1_IDDCF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id DCF', .T. }, ; //X3_TITULO
	{ 'Id DCF', .T. }, ; //X3_TITSPA
	{ 'Id DCF', .T. }, ; //X3_TITENG
	{ 'Identificador DCF', .T. }, ; //X3_DESCRIC
	{ 'Identificador DCF', .T. }, ; //X3_DESCSPA
	{ 'DCF Idenfier', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SD1', .T. }, ; //X3_ARQUIVO
	{ 'P0', .T. }, ; //X3_ORDEM
	{ 'D1_CODDIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód Distrib', .T. }, ; //X3_TITULO
	{ 'Cod Distrib', .T. }, ; //X3_TITSPA
	{ 'Distr Code', .T. }, ; //X3_TITENG
	{ 'Código Distribuição', .T. }, ; //X3_DESCRIC
	{ 'Codigo Distribucion', .T. }, ; //X3_DESCSPA
	{ 'Distribution Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SD1', .F. }, ; //X3_ARQUIVO
	{ '02', .F. }, ; //X3_ORDEM
	{ 'D1_ITEM', .F. }, ; //X3_CAMPO
	{ 'C', .F. }, ; //X3_TIPO
	{ 4	, .F. }, ; //X3_TAMANHO
	{ 0	, .F. }, ; //X3_DECIMAL
	{ 'Item NF', .F. }, ; //X3_TITULO
	{ 'Item Factura', .F. }, ; //X3_TITSPA
	{ 'NF Item', .F. }, ; //X3_TITENG
	{ 'Item da Nota Fiscal', .F. }, ; //X3_DESCRIC
	{ 'Item de la Factura', .F. }, ; //X3_DESCSPA
	{ 'Item of Invoice', .F. }, ; //X3_DESCENG
	{ '@!', .F. }, ; //X3_PICTURE
	{ '.F.', .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .F. }, ; //X3_RELACAO
	{ '', .F. }, ; //X3_F3
	{ 1, .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .F. }, ; //X3_RESERV
	{ '', .F. }, ; //X3_CHECK
	{ '', .F. }, ; //X3_TRIGGER
	{ 'S', .F. }, ; //X3_PROPRI
	{ 'N', .F. }, ; //X3_BROWSE
	{ 'V', .F. }, ; //X3_VISUAL
	{ '', .F. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .F. }, ; //X3_CBOX
	{ '', .F. }, ; //X3_CBOXSPA
	{ '', .F. }, ; //X3_CBOXENG
	{ '', .F. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .F. }, ; //X3_INIBRW
	{ '', .F. }, ; //X3_GRPSXG
	{ '', .F. }, ; //X3_FOLDER
	{ '', .F. }, ; //X3_CONDSQL
	{ '', .F. }, ; //X3_CHKSQL
	{ 'N', .F. }, ; //X3_IDXSRV
	{ 'N', .F. }, ; //X3_ORTOGRA
	{ '', .F. }, ; //X3_TELA
	{ '1', .F. }, ; //X3_POSLGT
	{ 'N', .F. }, ; //X3_IDXFLD
	{ '', .F. }, ; //X3_AGRUP
	{ 'N', .F. }, ; //X3_MODAL
	{ 'S', .F. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SD1', .F. }, ; //X3_ARQUIVO
	{ '24', .F. }, ; //X3_ORDEM
	{ 'D1_FORNECE', .F. }, ; //X3_CAMPO
	{ 'C', .F. }, ; //X3_TIPO
	{ 6	, .F. }, ; //X3_TAMANHO
	{ 0	, .F. }, ; //X3_DECIMAL
	{ 'Forn/Cliente', .F. }, ; //X3_TITULO
	{ 'Prov/Cliente', .F. }, ; //X3_TITSPA
	{ 'Sup/Cust', .F. }, ; //X3_TITENG
	{ 'Codigo do Forn/Cliente', .F. }, ; //X3_DESCRIC
	{ 'Codigo de Prov/Cliente', .F. }, ; //X3_DESCSPA
	{ 'Supplier/Customer Code', .F. }, ; //X3_DESCENG
	{ '@!', .F. }, ; //X3_PICTURE
	{ '', .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .F. }, ; //X3_RELACAO
	{ '', .F. }, ; //X3_F3
	{ 1, .F. }, ; //X3_NIVEL
	{ Chr(148) + Chr(192), .F. }, ; //X3_RESERV
	{ '', .F. }, ; //X3_CHECK
	{ '', .F. }, ; //X3_TRIGGER
	{ 'S', .F. }, ; //X3_PROPRI
	{ 'N', .F. }, ; //X3_BROWSE
	{ '', .F. }, ; //X3_VISUAL
	{ '', .F. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .F. }, ; //X3_CBOX
	{ '', .F. }, ; //X3_CBOXSPA
	{ '', .F. }, ; //X3_CBOXENG
	{ '', .F. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .F. }, ; //X3_INIBRW
	{ '001', .F. }, ; //X3_GRPSXG
	{ '', .F. }, ; //X3_FOLDER
	{ '', .F. }, ; //X3_CONDSQL
	{ '', .F. }, ; //X3_CHKSQL
	{ 'S', .F. }, ; //X3_IDXSRV
	{ 'N', .F. }, ; //X3_ORTOGRA
	{ '', .F. }, ; //X3_TELA
	{ '1', .F. }, ; //X3_POSLGT
	{ 'N', .F. }, ; //X3_IDXFLD
	{ '', .F. }, ; //X3_AGRUP
	{ 'S', .F. }, ; //X3_MODAL
	{ 'S', .F. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SD1', .F. }, ; //X3_ARQUIVO
	{ '25', .F. }, ; //X3_ORDEM
	{ 'D1_LOJA', .F. }, ; //X3_CAMPO
	{ 'C', .F. }, ; //X3_TIPO
	{ 2	, .F. }, ; //X3_TAMANHO
	{ 0	, .F. }, ; //X3_DECIMAL
	{ 'Loja', .F. }, ; //X3_TITULO
	{ 'Tienda', .F. }, ; //X3_TITSPA
	{ 'Store', .F. }, ; //X3_TITENG
	{ 'Loja do Forn/Cliente', .F. }, ; //X3_DESCRIC
	{ 'Tienda de Prov/Cliente', .F. }, ; //X3_DESCSPA
	{ 'Supplier/Customer Store', .F. }, ; //X3_DESCENG
	{ '@!', .F. }, ; //X3_PICTURE
	{ '', .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .F. }, ; //X3_RELACAO
	{ '', .F. }, ; //X3_F3
	{ 1, .F. }, ; //X3_NIVEL
	{ Chr(148) + Chr(192), .F. }, ; //X3_RESERV
	{ '', .F. }, ; //X3_CHECK
	{ '', .F. }, ; //X3_TRIGGER
	{ 'S', .F. }, ; //X3_PROPRI
	{ 'N', .F. }, ; //X3_BROWSE
	{ '', .F. }, ; //X3_VISUAL
	{ '', .F. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .F. }, ; //X3_CBOX
	{ '', .F. }, ; //X3_CBOXSPA
	{ '', .F. }, ; //X3_CBOXENG
	{ '', .F. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .F. }, ; //X3_INIBRW
	{ '002', .F. }, ; //X3_GRPSXG
	{ '', .F. }, ; //X3_FOLDER
	{ '', .F. }, ; //X3_CONDSQL
	{ '', .F. }, ; //X3_CHKSQL
	{ 'N', .F. }, ; //X3_IDXSRV
	{ 'N', .F. }, ; //X3_ORTOGRA
	{ '', .F. }, ; //X3_TELA
	{ '1', .F. }, ; //X3_POSLGT
	{ 'N', .F. }, ; //X3_IDXFLD
	{ '', .F. }, ; //X3_AGRUP
	{ 'N', .F. }, ; //X3_MODAL
	{ 'S', .F. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SD1', .F. }, ; //X3_ARQUIVO
	{ '32', .F. }, ; //X3_ORDEM
	{ 'D1_SERIE', .F. }, ; //X3_CAMPO
	{ 'C', .F. }, ; //X3_TIPO
	{ 3	, .F. }, ; //X3_TAMANHO
	{ 0	, .F. }, ; //X3_DECIMAL
	{ 'Série', .F. }, ; //X3_TITULO
	{ 'Serie', .F. }, ; //X3_TITSPA
	{ 'Series', .F. }, ; //X3_TITENG
	{ 'Série da Nota Fiscal', .F. }, ; //X3_DESCRIC
	{ 'Serie de la Factura', .F. }, ; //X3_DESCSPA
	{ 'Invoice Series', .F. }, ; //X3_DESCENG
	{ '@!', .F. }, ; //X3_PICTURE
	{ '', .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .F. }, ; //X3_RELACAO
	{ '', .F. }, ; //X3_F3
	{ 1, .F. }, ; //X3_NIVEL
	{ Chr(148) + Chr(192), .F. }, ; //X3_RESERV
	{ '', .F. }, ; //X3_CHECK
	{ '', .F. }, ; //X3_TRIGGER
	{ 'S', .F. }, ; //X3_PROPRI
	{ 'N', .F. }, ; //X3_BROWSE
	{ '', .F. }, ; //X3_VISUAL
	{ '', .F. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .F. }, ; //X3_CBOX
	{ '', .F. }, ; //X3_CBOXSPA
	{ '', .F. }, ; //X3_CBOXENG
	{ '', .F. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .F. }, ; //X3_INIBRW
	{ '', .F. }, ; //X3_GRPSXG
	{ '', .F. }, ; //X3_FOLDER
	{ '', .F. }, ; //X3_CONDSQL
	{ '', .F. }, ; //X3_CHKSQL
	{ 'N', .F. }, ; //X3_IDXSRV
	{ 'N', .F. }, ; //X3_ORTOGRA
	{ '', .F. }, ; //X3_TELA
	{ '1', .F. }, ; //X3_POSLGT
	{ 'N', .F. }, ; //X3_IDXFLD
	{ '', .F. }, ; //X3_AGRUP
	{ 'N', .F. }, ; //X3_MODAL
	{ 'S', .F. }} ) //X3_PYME
//
// Campos Tabela SD3
//
aAdd( aSX3, { ;
	{ 'SD3', .T. }, ; //X3_ARQUIVO
	{ '91', .T. }, ; //X3_ORDEM
	{ 'D3_IDDCF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id DCF', .T. }, ; //X3_TITULO
	{ 'Id DCF', .T. }, ; //X3_TITSPA
	{ 'Id DCF', .T. }, ; //X3_TITENG
	{ 'Identificador DCF', .T. }, ; //X3_DESCRIC
	{ 'Identificador DCF', .T. }, ; //X3_DESCSPA
	{ 'DCF Idenfier', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SD3', .T. }, ; //X3_ARQUIVO
	{ '38', .T. }, ; //X3_ORDEM
	{ 'D3_DTVALID', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Valid. Lote', .T. }, ; //X3_TITULO
	{ 'Vald.Lote', .T. }, ; //X3_TITSPA
	{ 'Lot Validity', .T. }, ; //X3_TITENG
	{ 'Validade do Lote inform.', .T. }, ; //X3_DESCRIC
	{ 'Validez del Lote Infor', .T. }, ; //X3_DESCSPA
	{ 'Informed Lot Validity', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'A240DtVali()'														, .T. }, ; //X3_VALID
	{ Chr(172) + Chr(176) + Chr(128) + Chr(129) + Chr(128) + ;
	Chr(137) + Chr(248) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(148) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SD3', .T. }, ; //X3_ARQUIVO
	{ '40', .T. }, ; //X3_ORDEM
	{ 'D3_NUMSERI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Num de Série', .T. }, ; //X3_TITULO
	{ 'Nº de Serie', .T. }, ; //X3_TITSPA
	{ 'Serial No.', .T. }, ; //X3_TITENG
	{ 'Num de Série do Produto', .T. }, ; //X3_DESCRIC
	{ 'Nº de Serie del Producto', .T. }, ; //X3_DESCSPA
	{ 'Product Series Numb', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'A240NumSer()'														, .T. }, ; //X3_VALID
	{ Chr(172) + Chr(220) + Chr(128) + Chr(129) + Chr(128) + ;
	Chr(137) + Chr(248) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(130) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DC5
//
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'DC5_DESSER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 55, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Desc Serviço', .T. }, ; //X3_TITULO
	{ 'Desc Servic.', .T. }, ; //X3_TITSPA
	{ 'Service Desc', .T. }, ; //X3_TITENG
	{ 'Descrição do serviço', .T. }, ; //X3_DESCRIC
	{ 'Descripcion del servicio', .T. }, ; //X3_DESCSPA
	{ 'Service Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Iif(Inclui,"",Tabela("L4",DC5->DC5_SERVIC,.F.))', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(146) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Tabela("L4",DC5->DC5_SERVIC,.F.)', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'DC5_DESTAR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 55, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Desc Tarefa', .T. }, ; //X3_TITULO
	{ 'Desc Tarea', .T. }, ; //X3_TITSPA
	{ 'Task Descr.', .T. }, ; //X3_TITENG
	{ 'Descrição da Tarefa', .T. }, ; //X3_DESCRIC
	{ 'Descripcion de la Tarea', .T. }, ; //X3_DESCSPA
	{ 'Task Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'StaticCall(WMSA070,GetDesField,A,B)', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(146) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Tabela("L2",DC5->DC5_TAREFA,.F.)', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'DC5_OPERAC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Operacao', .T. }, ; //X3_TITULO
	{ 'Operación', .T. }, ; //X3_TITSPA
	{ 'Operation', .T. }, ; //X3_TITENG
	{ 'Operação', .T. }, ; //X3_DESCRIC
	{ 'Operación', .T. }, ; //X3_DESCSPA
	{ 'Operation', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SX5","LY"+M->DC5_OPERAC) .And. ExistChav("DC5",M->DC5_OPERAC)', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'LY', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ 'StaticCall(WMSA070,WhenField,A,B)' , .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ '', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'DC5_DESOPE', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 55, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Des Operação', .T. }, ; //X3_TITULO
	{ 'Des Operac', .T. }, ; //X3_TITSPA
	{ 'Oper Descr', .T. }, ; //X3_TITENG
	{ 'Descrição da Operação', .T. }, ; //X3_DESCRIC
	{ 'Descripción operación', .T. }, ; //X3_DESCSPA
	{ 'Operation Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'StaticCall(WMSA070,GetDesField,A,B)', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(146) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Tabela("LY",DC5->DC5_OPERAC,.F.)', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '33', .T. }, ; //X3_ORDEM
	{ 'DC5_BLQLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Bloq. Lote', .T. }, ; //X3_TITULO
	{ 'Bloq. Lote', .T. }, ; //X3_TITSPA
	{ 'Block Lot', .T. }, ; //X3_TITENG
	{ 'Bloqueia Lote?', .T. }, ; //X3_DESCRIC
	{ '¿Bloquea Lote?', .T. }, ; //X3_DESCSPA
	{ 'Block Lot?', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Sí;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '34', .T. }, ; //X3_ORDEM
	{ 'DC5_BLQSRV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Blq Serviço', .T. }, ; //X3_TITULO
	{ 'Blq Servicio', .T. }, ; //X3_TITSPA
	{ 'Block Serv', .T. }, ; //X3_TITENG
	{ 'Bloqueia Serviço', .T. }, ; //X3_DESCRIC
	{ 'Bloquea servicio', .T. }, ; //X3_DESCSPA
	{ 'Block Service', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Sí;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '32', .T. }, ; //X3_ORDEM
	{ 'DC5_LIBPED', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lib. Pedido', .T. }, ; //X3_TITULO
	{ 'Lib. Pedido', .T. }, ; //X3_TITSPA
	{ 'Ord. Release', .T. }, ; //X3_TITENG
	{ 'Liberação de Pedido', .T. }, ; //X3_DESCRIC
	{ 'Liberación de Pedido', .T. }, ; //X3_DESCSPA
	{ 'Order Release', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("123456")'												, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Tarefa Separacao;2=Tarefa Conferencia;3=Conferencia Expedicao;4=Liberacao Manual;5=Romaneio Embarque;6=Montagem Volume', .T. }, ; //X3_CBOX
	{ '1=Tarea Separación;2=Tarea Conferencia;3=Conferencia Expedición;4=Desbloqueo Manual', .T. }, ; //X3_CBOXSPA
	{ '1=Separation Task;2=Conference Task;3=Dipatch Conference;4=Manual Release', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ 'StaticCall(WMSA070,WhenField,A,B)' , .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ '', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '33', .T. }, ; //X3_ORDEM
	{ 'DC5_MNTVOL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Mnt. Volume', .T. }, ; //X3_TITULO
	{ 'Mnt. Volumen', .T. }, ; //X3_TITSPA
	{ 'Mnt. Volume', .T. }, ; //X3_TITENG
	{ 'Mnt. Volume', .T. }, ; //X3_DESCRIC
	{ 'Mnt. Volumen', .T. }, ; //X3_DESCSPA
	{ 'Mnt. Volume', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("012")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"0"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '0=Não Utiliza;1=Durante a Separação;2=Posterior a Separação', .T. }, ; //X3_CBOX
	{ '0=No utiliza;1=Durante separación;2=Posterior a separación', .T. }, ; //X3_CBOXSPA
	{ '0=Not Use;1=During Separation;2=Later to Separation', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '"2"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '34', .T. }, ; //X3_ORDEM
	{ 'DC5_UPDEND', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Alt.End.Des.', .T. }, ; //X3_TITULO
	{ 'Mod.Ubic.Des', .T. }, ; //X3_TITSPA
	{ 'Edit Dest', .T. }, ; //X3_TITENG
	{ 'Altera Endereço Destino', .T. }, ; //X3_DESCRIC
	{ 'Mod. Ubic. Destino', .T. }, ; //X3_DESCSPA
	{ 'Edit Destination Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Nao', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '"2"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '35', .T. }, ; //X3_ORDEM
	{ 'DC5_UPDPRD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Alt.Prd.Conv', .T. }, ; //X3_TITULO
	{ 'Mod.Prod.Con', .T. }, ; //X3_TITSPA
	{ 'Edit Call Pr', .T. }, ; //X3_TITENG
	{ 'Altera Produto Convocação', .T. }, ; //X3_DESCRIC
	{ 'Modifica Prod. Convocac.', .T. }, ; //X3_DESCSPA
	{ 'Edit Call Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("123")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Não permite;2=Permite sem confirmação;3=Permite e solicita confirmação', .T. }, ; //X3_CBOX
	{ '1=No permite;2=Permite sin confirmación;3=Permite y solicita confirmación', .T. }, ; //X3_CBOXSPA
	{ '1=Not allow;2=Allow without confirmation;3=Allow and request confirmation', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '"1"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '36', .T. }, ; //X3_ORDEM
	{ 'DC5_DISSEP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dist. Separa', .T. }, ; //X3_TITULO
	{ 'Dist. Separa', .T. }, ; //X3_TITSPA
	{ 'Sep Distr', .T. }, ; //X3_TITENG
	{ 'Distribuição Separação', .T. }, ; //X3_DESCRIC
	{ 'Distribución separación', .T. }, ; //X3_DESCSPA
	{ 'Separation Distribution', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("0123")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"2"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Sí;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ 'StaticCall(WMSA070,WhenField,A,B)', .T. }, ; //X3_WHEN
	{ '"2"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '38', .T. }, ; //X3_ORDEM
	{ 'DC5_MNTEXC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Mt. Vol. Ex.', .T. }, ; //X3_TITULO
	{ 'Mt. Vol. Ex.', .T. }, ; //X3_TITSPA
	{ 'Excl Vol', .T. }, ; //X3_TITENG
	{ 'Montagem Volume Exclusiva', .T. }, ; //X3_DESCRIC
	{ 'Montaje volumen exclusivo', .T. }, ; //X3_DESCSPA
	{ 'Exclusive Volume Assembly', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("0123")'							, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"0"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '0=Não;1=Por Carga;2=Por Carga/Pedido;3=Por Loja/Cliente', .T. }, ; //X3_CBOX
	{ '0=Não;1=Por Carga;2=Por Carga/Pedido;3=Por Loja/Cliente', .T. }, ; //X3_CBOXSPA
	{ '0=Não;1=Por Carga;2=Por Carga/Pedido;3=Por Loja/Cliente', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ 'StaticCall(WMSA070,WhenField,A,B)', .F. }, ; //X3_WHEN
	{ '"0"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '41', .T. }, ; //X3_ORDEM
	{ 'DC5_BXESTO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Bx. Est. Req.', .T. }, ; //X3_TITULO
	{ 'Bj. Stoc. Re', .T. }, ; //X3_TITSPA
	{ 'Req Issue', .T. }, ; //X3_TITENG
	{ 'Baixa Estoque Requisição?', .T. }, ; //X3_DESCRIC
	{ '¿Baja stock Requis.?', .T. }, ; //X3_DESCSPA
	{ 'Issue Request Stock?', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Sí;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME		
//
// Campos Tabela D0H
//
aAdd( aSX3, { ;
	{ 'D0H', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D0H_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial', .T. }, ; //X3_DESCRIC
	{ 'Sucursal', .T. }, ; //X3_DESCSPA
	{ 'Branch', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ '', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0H', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D0H_CODEXP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Cód. Expedic', .T. }, ; //X3_TITULO
	{ 'Cód. Expedic', .T. }, ; //X3_TITSPA
	{ 'Dispatch Cd', .T. }, ; //X3_TITENG
	{ 'Código Expedição', .T. }, ; //X3_DESCRIC
	{ 'Código de expedición', .T. }, ; //X3_DESCSPA
	{ 'Dispatch Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ '', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0H', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D0H_IDDCF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Seq. Ident.', .T. }, ; //X3_TITULO
	{ 'Sec. Ident.', .T. }, ; //X3_TITSPA
	{ 'Ident. Seq.', .T. }, ; //X3_TITENG
	{ 'Sequência Identificadora', .T. }, ; //X3_DESCRIC
	{ 'Secuencia Identificacion', .T. }, ; //X3_DESCSPA
	{ 'Identification Sequence', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ '', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D0I
//
aAdd( aSX3, { ;
	{ 'D0I', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D0I_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do Sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal del sistema', .T. }, ; //X3_DESCSPA
	{ 'System Branch', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ '', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0I', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D0I_CODMNT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Mnt. Volume', .T. }, ; //X3_TITULO
	{ 'Mnt. Volume', .T. }, ; //X3_TITSPA
	{ 'Mnt. Volume', .T. }, ; //X3_TITENG
	{ 'Montagem de Volume', .T. }, ; //X3_DESCRIC
	{ 'Montaje de volumen', .T. }, ; //X3_DESCSPA
	{ 'Volume Assembly', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ '', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0I', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D0I_IDDCF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Seq. Ident.', .T. }, ; //X3_TITULO
	{ 'Seq. Ident.', .T. }, ; //X3_TITSPA
	{ 'Seq. Ident.', .T. }, ; //X3_TITENG
	{ 'Sequência Identificadora', .T. }, ; //X3_DESCRIC
	{ 'Secuencia Identificacion', .T. }, ; //X3_DESCSPA
	{ 'Identification Sequence', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ '', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D0J
//
aAdd( aSX3, { ;
	{ 'D0J', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D0J_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial', .T. }, ; //X3_DESCRIC
	{ 'Sucursal', .T. }, ; //X3_DESCSPA
	{ 'Branch', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ '', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T.}, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0J', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D0J_CODDIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Dist. Separa', .T. }, ; //X3_TITULO
	{ 'Dist. Separa', .T. }, ; //X3_TITSPA
	{ 'Sep Distr', .T. }, ; //X3_TITENG
	{ 'Distribuição Separação', .T. }, ; //X3_DESCRIC
	{ 'Distribución separación', .T. }, ; //X3_DESCSPA
	{ 'Separation Distribution', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ '', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0J', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D0J_IDDCF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Seq. Ident.', .T. }, ; //X3_TITULO
	{ 'Seq. Ident.', .T. }, ; //X3_TITSPA
	{ 'Ident Seq', .T. }, ; //X3_TITENG
	{ 'Sequência Identificadora', .T. }, ; //X3_DESCRIC
	{ 'Secuencia identificadora', .T. }, ; //X3_DESCSPA
	{ 'Identifier Sequence', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ '', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
Return