package iit.hdwp.ap.vo;

import java.util.List;

import iit.hdwp.cm.vo.CommonVO;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class ApprVO extends CommonVO {

	private Integer apprSeq;
	private Integer apprNo;
	private String keyId;
	private String keyIdNm;
	private String apprSe; //구분
	private String apprSeNm; //구분명
	private String state; //진행단계
	private String subject; //제목
	private String apprDate; //기안일자
	private String rafter; //기안자
	private String rafterNm; //기안자명
	private String etc; //의견
	private String rtnReas; //반려의견
	private String apprStep;
	private String prosState; //결재진행상테P04
	private String codeName;
	private String apprDt; //최종결재일자 마지막


	private String apprUserNm; //결재자

	private Integer apprDegree; //결재차수
	private Integer maxApprNo; //최고 결제 차수
	private String detailUrl;

	private String smsInfo;
	private String alertInfo;

	private String delYn;
	private String useYn;

	private List<ApprVO> list;

	//검색조건
	private String strDt;
	private String endDt;
	private String choice;
	private String choiceTx;


	/**
	 * @return the apprDt
	 */
	public String getApprDt() {
		return apprDt;
	}
	/**
	 * @param apprDt the apprDt to set
	 */
	public void setApprDt(String apprDt) {
		this.apprDt = apprDt;
	}
	//결재,반려 버튼 플래그
	private String btnFlag;

	/**
	 * @return the codeName
	 */
	public String getCodeName() {
		return codeName;
	}
	/**
	 * @param codeName the codeName to set
	 */
	public void setCodeName(String codeName) {
		this.codeName = codeName;
	}
	/**
	 * @return the keyId
	 */
	public String getKeyId() {
		return keyId;
	}
	/**
	 * @param keyId the keyId to set
	 */
	public void setKeyId(String keyId) {
		this.keyId = keyId;
	}
	/**
	 * @return the apprSe
	 */
	public String getApprSe() {
		return apprSe;
	}
	/**
	 * @param apprSe the apprSe to set
	 */
	public void setApprSe(String apprSe) {
		this.apprSe = apprSe;
	}
	/**
	 * @return the state
	 */
	public String getState() {
		return state;
	}
	/**
	 * @param state the state to set
	 */
	public void setState(String state) {
		this.state = state;
	}
	/**
	 * @return the subject
	 */
	public String getSubject() {
		return subject;
	}
	/**
	 * @param subject the subject to set
	 */
	public void setSubject(String subject) {
		this.subject = subject;
	}
	/**
	 * @return the apprDate
	 */
	public String getApprDate() {
		return apprDate;
	}
	/**
	 * @param apprDate the apprDate to set
	 */
	public void setApprDate(String apprDate) {
		this.apprDate = apprDate;
	}
	/**
	 * @return the rafter
	 */
	public String getRafter() {
		return rafter;
	}
	/**
	 * @param rafter the rafter to set
	 */
	public void setRafter(String rafter) {
		this.rafter = rafter;
	}
	/**
	 * @return the etc
	 */
	public String getEtc() {
		return etc;
	}
	/**
	 * @param etc the etc to set
	 */
	public void setEtc(String etc) {
		this.etc = etc;
	}
	/**
	 * @return the rafterNm
	 */
	public String getRafterNm() {
		return rafterNm;
	}
	/**
	 * @param rafterNm the rafterNm to set
	 */
	public void setRafterNm(String rafterNm) {
		this.rafterNm = rafterNm;
	}
	/**
	 * @return the apprDegree
	 */
	public Integer getApprDegree() {
		return apprDegree;
	}
	/**
	 * @param apprDegree the apprDegree to set
	 */
	public void setApprDegree(Integer apprDegree) {
		this.apprDegree = apprDegree;
	}
	/**
	 * @return the maxApprNo
	 */
	public Integer getMaxApprNo() {
		return maxApprNo;
	}
	/**
	 * @param maxApprNo the maxApprNo to set
	 */
	public void setMaxApprNo(Integer maxApprNo) {
		this.maxApprNo = maxApprNo;
	}
	/**
	 * @return the apprSeNm
	 */
	public String getApprSeNm() {
		return apprSeNm;
	}
	/**
	 * @param apprSeNm the apprSeNm to set
	 */
	public void setApprSeNm(String apprSeNm) {
		this.apprSeNm = apprSeNm;
	}
	/**
	 * @return the apprStep
	 */
	public String getApprStep() {
		return apprStep;
	}
	/**
	 * @param apprStep the apprStep to set
	 */
	public void setApprStep(String apprStep) {
		this.apprStep = apprStep;
	}
	/**
	 * @return the detailUrl
	 */
	public String getDetailUrl() {
		return detailUrl;
	}
	/**
	 * @param detailUrl the detailUrl to set
	 */
	public void setDetailUrl(String detailUrl) {
		this.detailUrl = detailUrl;
	}
	/**
	 * @return the keyIdNm
	 */
	public String getKeyIdNm() {
		return keyIdNm;
	}
	/**
	 * @param keyIdNm the keyIdNm to set
	 */
	public void setKeyIdNm(String keyIdNm) {
		this.keyIdNm = keyIdNm;
	}
	/**
	 * @return the smsInfo
	 */
	public String getSmsInfo() {
		return smsInfo;
	}
	/**
	 * @param smsInfo the smsInfo to set
	 */
	public void setSmsInfo(String smsInfo) {
		this.smsInfo = smsInfo;
	}
	/**
	 * @return the alertInfo
	 */
	public String getAlertInfo() {
		return alertInfo;
	}
	/**
	 * @param alertInfo the alertInfo to set
	 */
	public void setAlertInfo(String alertInfo) {
		this.alertInfo = alertInfo;
	}
	/**
	 * @return the apprUserNm
	 */
	public String getApprUserNm() {
		return apprUserNm;
	}
	/**
	 * @param apprUserNm the apprUserNm to set
	 */
	public void setApprUserNm(String apprUserNm) {
		this.apprUserNm = apprUserNm;
	}
	/**
	 * @return the list
	 */
	public List<ApprVO> getList() {
		return list;
	}
	/**
	 * @param list the list to set
	 */
	public void setList(List<ApprVO> list) {
		this.list = list;
	}
	/**
	 * @return the apprSeq
	 */
	public Integer getApprSeq() {
		return apprSeq;
	}
	/**
	 * @param apprSeq the apprSeq to set
	 */
	public void setApprSeq(Integer apprSeq) {
		this.apprSeq = apprSeq;
	}
	/**
	 * @return the apprNo
	 */
	public Integer getApprNo() {
		return apprNo;
	}
	/**
	 * @param apprNo the apprNo to set
	 */
	public void setApprNo(Integer apprNo) {
		this.apprNo = apprNo;
	}
	/**
	 * @return the rtnReas
	 */
	public String getRtnReas() {
		return rtnReas;
	}
	/**
	 * @param rtnReas the rtnReas to set
	 */
	public void setRtnReas(String rtnReas) {
		this.rtnReas = rtnReas;
	}
	/**
	 * @return the prosState
	 */
	public String getProsState() {
		return prosState;
	}
	/**
	 * @param prosState the prosState to set
	 */
	public void setProsState(String prosState) {
		this.prosState = prosState;
	}
	/**
	 * @return the strDt
	 */
	public String getStrDt() {
		return strDt;
	}
	/**
	 * @param strDt the strDt to set
	 */
	public void setStrDt(String strDt) {
		this.strDt = strDt;
	}
	/**
	 * @return the endDt
	 */
	public String getEndDt() {
		return endDt;
	}
	/**
	 * @param endDt the endDt to set
	 */
	public void setEndDt(String endDt) {
		this.endDt = endDt;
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
	/**
	 * @return the btnFlag
	 */
	public String getBtnFlag() {
		return btnFlag;
	}
	/**
	 * @param btnFlag the btnFlag to set
	 */
	public void setBtnFlag(String btnFlag) {
		this.btnFlag = btnFlag;
	}
	/**
	 * @return the delYn
	 */
	public String getDelYn() {
		return delYn;
	}
	/**
	 * @param delYn the delYn to set
	 */
	public void setDelYn(String delYn) {
		this.delYn = delYn;
	}
	/**
	 * @return the useYn
	 */
	public String getUseYn() {
		return useYn;
	}
	/**
	 * @param useYn the useYn to set
	 */
	public void setUseYn(String useYn) {
		this.useYn = useYn;
	}

}
