package iit.hdwp.cm.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Cm11VO extends CodeVO {
	//사용자 정보
	private String deptCd, deptNm, positonCd, positonNm, labDeptCd, labDeptNm;

	//결재
	private String apprMstCd, apprMstNm, apprUserId, apprUserNm, apprNo, apprSe;
	private String state, stateNm, rtnReas, apprSeq;
	private String apprDt, substId, substNm, prosState, prosStateNm, nowpos, apprDtlSeq;
	private String saveType, subject;
	//결재 일괄 저장
	private List<Cm11VO> gridList;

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
	 * @return the saveType
	 */
	public String getSaveType() {
		return saveType;
	}
	/**
	 * @param saveType the saveType to set
	 */
	public void setSaveType(String saveType) {
		this.saveType = saveType;
	}
	/**
	 * @return the stateNm
	 */
	public String getStateNm() {
		return stateNm;
	}
	/**
	 * @param stateNm the stateNm to set
	 */
	public void setStateNm(String stateNm) {
		this.stateNm = stateNm;
	}
	/**
	 * @return the prosStateNm
	 */
	public String getProsStateNm() {
		return prosStateNm;
	}
	/**
	 * @param prosStateNm the prosStateNm to set
	 */
	public void setProsStateNm(String prosStateNm) {
		this.prosStateNm = prosStateNm;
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
	 * @return the substNm
	 */
	public String getSubstNm() {
		return substNm;
	}
	/**
	 * @param substNm the substNm to set
	 */
	public void setSubstNm(String substNm) {
		this.substNm = substNm;
	}
	/**
	 * @return the gridList
	 */
	public List<Cm11VO> getGridList() {
		return gridList;
	}
	/**
	 * @param gridList the gridList to set
	 */
	public void setGridList(List<Cm11VO> gridList) {
		this.gridList = gridList;
	}
	/**
	 * @return the deptCd
	 */
	public String getDeptCd() {
		return deptCd;
	}
	/**
	 * @param deptCd the deptCd to set
	 */
	public void setDeptCd(String deptCd) {
		this.deptCd = deptCd;
	}
	/**
	 * @return the deptNm
	 */
	public String getDeptNm() {
		return deptNm;
	}
	/**
	 * @param deptNm the deptNm to set
	 */
	public void setDeptNm(String deptNm) {
		this.deptNm = deptNm;
	}
	/**
	 * @return the positonCd
	 */
	public String getPositonCd() {
		return positonCd;
	}
	/**
	 * @param positonCd the positonCd to set
	 */
	public void setPositonCd(String positonCd) {
		this.positonCd = positonCd;
	}
	/**
	 * @return the positonNm
	 */
	public String getPositonNm() {
		return positonNm;
	}
	/**
	 * @param positonNm the positonNm to set
	 */
	public void setPositonNm(String positonNm) {
		this.positonNm = positonNm;
	}
	/**
	 * @return the labDeptCd
	 */
	public String getLabDeptCd() {
		return labDeptCd;
	}
	/**
	 * @param labDeptCd the labDeptCd to set
	 */
	public void setLabDeptCd(String labDeptCd) {
		this.labDeptCd = labDeptCd;
	}
	/**
	 * @return the labDeptNm
	 */
	public String getLabDeptNm() {
		return labDeptNm;
	}
	/**
	 * @param labDeptNm the labDeptNm to set
	 */
	public void setLabDeptNm(String labDeptNm) {
		this.labDeptNm = labDeptNm;
	}
	/**
	 * @return the apprMstCd
	 */
	public String getApprMstCd() {
		return apprMstCd;
	}
	/**
	 * @param apprMstCd the apprMstCd to set
	 */
	public void setApprMstCd(String apprMstCd) {
		this.apprMstCd = apprMstCd;
	}
	/**
	 * @return the apprMstNm
	 */
	public String getApprMstNm() {
		return apprMstNm;
	}
	/**
	 * @param apprMstNm the apprMstNm to set
	 */
	public void setApprMstNm(String apprMstNm) {
		this.apprMstNm = apprMstNm;
	}
	/**
	 * @return the apprUserId
	 */
	public String getApprUserId() {
		return apprUserId;
	}
	/**
	 * @param apprUserId the apprUserId to set
	 */
	public void setApprUserId(String apprUserId) {
		this.apprUserId = apprUserId;
	}
	/**
	 * @return the apprNo
	 */
	public String getApprNo() {
		return apprNo;
	}
	/**
	 * @param apprNo the apprNo to set
	 */
	public void setApprNo(String apprNo) {
		this.apprNo = apprNo;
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
	 * @return the apprSeq
	 */
	public String getApprSeq() {
		return apprSeq;
	}
	/**
	 * @param apprSeq the apprSeq to set
	 */
	public void setApprSeq(String apprSeq) {
		this.apprSeq = apprSeq;
	}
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
	/**
	 * @return the substId
	 */
	public String getSubstId() {
		return substId;
	}
	/**
	 * @param substId the substId to set
	 */
	public void setSubstId(String substId) {
		this.substId = substId;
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
	 * @return the nowpos
	 */
	public String getNowpos() {
		return nowpos;
	}
	/**
	 * @param nowpos the nowpos to set
	 */
	public void setNowpos(String nowpos) {
		this.nowpos = nowpos;
	}
	/**
	 * @return the apprDtlSeq
	 */
	public String getApprDtlSeq() {
		return apprDtlSeq;
	}
	/**
	 * @param apprDtlSeq the apprDtlSeq to set
	 */
	public void setApprDtlSeq(String apprDtlSeq) {
		this.apprDtlSeq = apprDtlSeq;
	}
}
