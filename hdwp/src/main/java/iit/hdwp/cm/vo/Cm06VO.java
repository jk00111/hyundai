package iit.hdwp.cm.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Cm06VO extends CodeVO {
	private String smsSe, smsMsg, hSubject, hMsgType, smsSeq;
	private String hRequestTime, hSendTime, hSendName, hSendPhone;
	private String hCmid, hDestName, hDestPhone;
	private String reportTime, sendTime;
	private String hSendTimeCheck;
	//현대 sms 테이블 키, 전송여부
	private String cmId, sendYn;
	//group
	private String smsMstCd, smsMstNm, smsDtlSeq, smsUserId;

	private String saveType;

	//부서, 포지션
	private String deptName, positionName;

	private List<Cm06VO> gridList;

	//예약문자
	private String hResTime;
	/**
	 * @return the hResTime
	 */
	public String gethResTime() {
		return hResTime;
	}
	/**
	 * @param hResTime the hResTime to set
	 */
	public void sethResTime(String hResTime) {
		this.hResTime = hResTime;
	}
	/**
	 * @return the sendYn
	 */
	public String getSendYn() {
		return sendYn;
	}
	/**
	 * @param sendYn the sendYn to set
	 */
	public void setSendYn(String sendYn) {
		this.sendYn = sendYn;
	}
	/**
	 * @return the cmId
	 */
	public String getCmId() {
		return cmId;
	}
	/**
	 * @param cmId the cmId to set
	 */
	public void setCmId(String cmId) {
		this.cmId = cmId;
	}
	/**
	 * @return the deptName
	 */
	public String getDeptName() {
		return deptName;
	}
	/**
	 * @param deptName the deptName to set
	 */
	public void setDeptName(String deptName) {
		this.deptName = deptName;
	}
	/**
	 * @return the positionName
	 */
	public String getPositionName() {
		return positionName;
	}
	/**
	 * @param positionName the positionName to set
	 */
	public void setPositionName(String positionName) {
		this.positionName = positionName;
	}
	/**
	 * @return the hSendTimeCheck
	 */
	public String gethSendTimeCheck() {
		return hSendTimeCheck;
	}
	/**
	 * @param hSendTimeCheck the hSendTimeCheck to set
	 */
	public void sethSendTimeCheck(String hSendTimeCheck) {
		this.hSendTimeCheck = hSendTimeCheck;
	}
	/**
	 * @return the smsMsg
	 */
	public String getSmsMsg() {
		return smsMsg;
	}
	/**
	 * @param smsMsg the smsMsg to set
	 */
	public void setSmsMsg(String smsMsg) {
		this.smsMsg = smsMsg;
	}
	/**
	 * @return the hSubject
	 */
	public String gethSubject() {
		return hSubject;
	}
	/**
	 * @param hSubject the hSubject to set
	 */
	public void sethSubject(String hSubject) {
		this.hSubject = hSubject;
	}
	/**
	 * @return the hMsgType
	 */
	public String gethMsgType() {
		return hMsgType;
	}
	/**
	 * @param hMsgType the hMsgType to set
	 */
	public void sethMsgType(String hMsgType) {
		this.hMsgType = hMsgType;
	}
	/**
	 * @return the smsSeq
	 */
	public String getSmsSeq() {
		return smsSeq;
	}
	/**
	 * @param smsSeq the smsSeq to set
	 */
	public void setSmsSeq(String smsSeq) {
		this.smsSeq = smsSeq;
	}
	/**
	 * @return the hRequestTime
	 */
	public String gethRequestTime() {
		return hRequestTime;
	}
	/**
	 * @param hRequestTime the hRequestTime to set
	 */
	public void sethRequestTime(String hRequestTime) {
		this.hRequestTime = hRequestTime;
	}
	/**
	 * @return the hSendTime
	 */
	public String gethSendTime() {
		return hSendTime;
	}
	/**
	 * @param hSendTime the hSendTime to set
	 */
	public void sethSendTime(String hSendTime) {
		this.hSendTime = hSendTime;
	}
	/**
	 * @return the hSendName
	 */
	public String gethSendName() {
		return hSendName;
	}
	/**
	 * @param hSendName the hSendName to set
	 */
	public void sethSendName(String hSendName) {
		this.hSendName = hSendName;
	}
	/**
	 * @return the hSendPhone
	 */
	public String gethSendPhone() {
		return hSendPhone;
	}
	/**
	 * @param hSendPhone the hSendPhone to set
	 */
	public void sethSendPhone(String hSendPhone) {
		this.hSendPhone = hSendPhone;
	}
	/**
	 * @return the hCmid
	 */
	public String gethCmid() {
		return hCmid;
	}
	/**
	 * @param hCmid the hCmid to set
	 */
	public void sethCmid(String hCmid) {
		this.hCmid = hCmid;
	}
	/**
	 * @return the hDestName
	 */
	public String gethDestName() {
		return hDestName;
	}
	/**
	 * @param hDestName the hDestName to set
	 */
	public void sethDestName(String hDestName) {
		this.hDestName = hDestName;
	}
	/**
	 * @return the hDestPhone
	 */
	public String gethDestPhone() {
		return hDestPhone;
	}
	/**
	 * @param hDestPhone the hDestPhone to set
	 */
	public void sethDestPhone(String hDestPhone) {
		this.hDestPhone = hDestPhone;
	}
	/**
	 * @return the reportTime
	 */
	public String getReportTime() {
		return reportTime;
	}
	/**
	 * @param reportTime the reportTime to set
	 */
	public void setReportTime(String reportTime) {
		this.reportTime = reportTime;
	}
	/**
	 * @return the sendTime
	 */
	public String getSendTime() {
		return sendTime;
	}
	/**
	 * @param sendTime the sendTime to set
	 */
	public void setSendTime(String sendTime) {
		this.sendTime = sendTime;
	}
	/**
	 * @return the smsDtlSeq
	 */
	public String getSmsDtlSeq() {
		return smsDtlSeq;
	}
	/**
	 * @param smsDtlSeq the smsDtlSeq to set
	 */
	public void setSmsDtlSeq(String smsDtlSeq) {
		this.smsDtlSeq = smsDtlSeq;
	}
	/**
	 * @return the smsUserId
	 */
	public String getSmsUserId() {
		return smsUserId;
	}
	/**
	 * @param smsUserId the smsUserId to set
	 */
	public void setSmsUserId(String smsUserId) {
		this.smsUserId = smsUserId;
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
	 * @return the gridList
	 */
	public List<Cm06VO> getGridList() {
		return gridList;
	}
	/**
	 * @param gridList the gridList to set
	 */
	public void setGridList(List<Cm06VO> gridList) {
		this.gridList = gridList;
	}
	/**
	 * @return the smsMstCd
	 */
	public String getSmsMstCd() {
		return smsMstCd;
	}
	/**
	 * @param smsMstCd the smsMstCd to set
	 */
	public void setSmsMstCd(String smsMstCd) {
		this.smsMstCd = smsMstCd;
	}
	/**
	 * @return the smsMstNm
	 */
	public String getSmsMstNm() {
		return smsMstNm;
	}
	/**
	 * @param smsMstNm the smsMstNm to set
	 */
	public void setSmsMstNm(String smsMstNm) {
		this.smsMstNm = smsMstNm;
	}
	/**
	 * @return the smsSe
	 */
	public String getSmsSe() {
		return smsSe;
	}
	/**
	 * @param smsSe the smsSe to set
	 */
	public void setSmsSe(String smsSe) {
		this.smsSe = smsSe;
	}
}
