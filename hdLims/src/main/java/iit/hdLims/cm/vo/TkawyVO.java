package iit.hdLims.cm.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import iit.hdLims.cm.vo.CommonVO;

@JsonIgnoreProperties(ignoreUnknown=true)
public class TkawyVO extends CommonVO {
    private Integer   tkawyIdx     ; /* 대외기관IDX              NUMBER(22)     */
    private String brofc           ; /* 점                       VARCHAR2(20)   */
    private String tkawyDt         ; /* 수검일자                 VARCHAR2(10)   */
    private String tkawyObj        ; /* 점검목적                 VARCHAR2(200)  */
    private String tkawyInstt      ; /* 수검소속_P08             VARCHAR2(6)    */
    private String tkawyInsttNm;  //수검소속 명
    private String tkawyInsttTx    ; /* 수검소속_텍스트          VARCHAR2(100)  */
    private String tkawyNm         ; /* 수검점검자명             VARCHAR2(100)  */
    private String chckCchYn       ; /* 점검구분_지도            VARCHAR2(1)    */
    private String chckPiuYn       ; /* 점검구분_수거            VARCHAR2(1)    */
    private String   chckContent  ; /* 점검내용                 CLOB(4000)     */
    private Integer   managt       ; /* 조치사항                 CLOB(4000)     */
    private Integer   tkawyFileId  ; /* 수거증첨부ID             NUMBER(22)     */
    //private String alertId      ; /* 알림ID                   NUMBER(22)     */
    //private String smsId        ; /* SMS발송ID                NUMBER(22)     */
    //private String apprId       ; /* 결재ID                   NUMBER(22)     */
    private String tkawyState      ; /* 진행상태_P13             VARCHAR2(6)    */

 //   private List<TkawyChkVO> checkList; /* checkList */

    /** 검색조건*/
    private String tkawyDtStr;
    private String tkawyDtEnd;
    private String choice;
    private String choiceTx;
    
    
	/**
	 * @return the chckContent
	 */
	public String getChckContent() {
		return chckContent;
	}
	/**
	 * @param chckContent the chckContent to set
	 */
	public void setChckContent(String chckContent) {
		this.chckContent = chckContent;
	}
	/**
	 * @return the tkawyIdx
	 */
	public Integer getTkawyIdx() {
		return tkawyIdx;
	}
	/**
	 * @param tkawyIdx the tkawyIdx to set
	 */
	public void setTkawyIdx(Integer tkawyIdx) {
		this.tkawyIdx = tkawyIdx;
	}
	/**
	 * @return the brofc
	 */
	public String getBrofc() {
		return brofc;
	}
	/**
	 * @param brofc the brofc to set
	 */
	public void setBrofc(String brofc) {
		this.brofc = brofc;
	}
	/**
	 * @return the tkawyDt
	 */
	public String getTkawyDt() {
		return tkawyDt;
	}
	/**
	 * @param tkawyDt the tkawyDt to set
	 */
	public void setTkawyDt(String tkawyDt) {
		this.tkawyDt = tkawyDt;
	}
	/**
	 * @return the tkawyObj
	 */
	public String getTkawyObj() {
		return tkawyObj;
	}
	/**
	 * @param tkawyObj the tkawyObj to set
	 */
	public void setTkawyObj(String tkawyObj) {
		this.tkawyObj = tkawyObj;
	}
	/**
	 * @return the tkawyInstt
	 */
	public String getTkawyInstt() {
		return tkawyInstt;
	}
	/**
	 * @param tkawyInstt the tkawyInstt to set
	 */
	public void setTkawyInstt(String tkawyInstt) {
		this.tkawyInstt = tkawyInstt;
	}
	/**
	 * @return the tkawyInsttTx
	 */
	public String getTkawyInsttTx() {
		return tkawyInsttTx;
	}
	/**
	 * @param tkawyInsttTx the tkawyInsttTx to set
	 */
	public void setTkawyInsttTx(String tkawyInsttTx) {
		this.tkawyInsttTx = tkawyInsttTx;
	}
	/**
	 * @return the tkawyNm
	 */
	public String getTkawyNm() {
		return tkawyNm;
	}
	/**
	 * @param tkawyNm the tkawyNm to set
	 */
	public void setTkawyNm(String tkawyNm) {
		this.tkawyNm = tkawyNm;
	}
	/**
	 * @return the chckCchYn
	 */
	public String getChckCchYn() {
		return chckCchYn;
	}
	/**
	 * @param chckCchYn the chckCchYn to set
	 */
	public void setChckCchYn(String chckCchYn) {
		this.chckCchYn = chckCchYn;
	}
	/**
	 * @return the chckPiuYn
	 */
	public String getChckPiuYn() {
		return chckPiuYn;
	}
	/**
	 * @param chckPiuYn the chckPiuYn to set
	 */
	public void setChckPiuYn(String chckPiuYn) {
		this.chckPiuYn = chckPiuYn;
	}
	
	/**
	 * @return the managt
	 */
	public Integer getManagt() {
		return managt;
	}
	/**
	 * @param managt the managt to set
	 */
	public void setManagt(Integer managt) {
		this.managt = managt;
	}
	/**
	 * @return the tkawyFileId
	 */
	public Integer getTkawyFileId() {
		return tkawyFileId;
	}
	/**
	 * @param tkawyFileId the tkawyFileId to set
	 */
	public void setTkawyFileId(Integer tkawyFileId) {
		this.tkawyFileId = tkawyFileId;
	}
	/**
	 * @return the tkawyState
	 */
	public String getTkawyState() {
		return tkawyState;
	}
	/**
	 * @param tkawyState the tkawyState to set
	 */
	public void setTkawyState(String tkawyState) {
		this.tkawyState = tkawyState;
	}
	/**
	 * @return the checkList
	 */
//	public List<TkawyChkVO> getCheckList() {
//		return checkList;
//	}
	/**
	 * @param checkList the checkList to set
	 */
//	public void setCheckList(List<TkawyChkVO> checkList) {
//		this.checkList = checkList;
//	}
	/**
	 * @return the tkawyInsttNm
	 */
	public String getTkawyInsttNm() {
		return tkawyInsttNm;
	}
	/**
	 * @param tkawyInsttNm the tkawyInsttNm to set
	 */
	public void setTkawyInsttNm(String tkawyInsttNm) {
		this.tkawyInsttNm = tkawyInsttNm;
	}
	/**
	 * @return the tkawyDtStr
	 */
	public String getTkawyDtStr() {
		return tkawyDtStr;
	}
	/**
	 * @param tkawyDtStr the tkawyDtStr to set
	 */
	public void setTkawyDtStr(String tkawyDtStr) {
		this.tkawyDtStr = tkawyDtStr;
	}
	/**
	 * @return the tkawyDtEnd
	 */
	public String getTkawyDtEnd() {
		return tkawyDtEnd;
	}
	/**
	 * @param tkawyDtEnd the tkawyDtEnd to set
	 */
	public void setTkawyDtEnd(String tkawyDtEnd) {
		this.tkawyDtEnd = tkawyDtEnd;
	}
	/**
	 * @return the choice
	 */
	public String getChoice() {
		return choice;
	}
	/**
	 * @param choice the choice to set
	 */
	public void setChoice(String choice) {
		this.choice = choice;
	}
	/**
	 * @return the choiceTx
	 */
	public String getChoiceTx() {
		return choiceTx;
	}
	/**
	 * @param choiceTx the choiceTx to set
	 */
	public void setChoiceTx(String choiceTx) {
		this.choiceTx = choiceTx;
	}

}
