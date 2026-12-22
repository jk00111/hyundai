package iit.hdwp.cm.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class CommonVO {
	private String createId        ; /* 생성자ID                 VARCHAR2(20)   */
    private String createDate      ; /* 생성일                   DATE(7)        */
    private String updateId        ; /* 수정자ID                 VARCHAR2(20)   */
    private String updateDate      ; /* 수정일                   DATE(7)        */
    private String userId, userNm  ;

    private String srcMenuCd;

    //알람 data
    private Cm07VO cm07VO;
    //결재 data
    private Cm11VO cm11VO;
    //SMS data
    private Cm06VO cm06VO;
    //알람 아이디
    private String alertId;
    //결재 아이디
    private String apprId;
    //파일 아이디
    private String fileId;
    //sms 아이디
    private String smsId;

    //보기모드
    private String viewMode;
    //조회 role
    private Integer viewRole;

    //카운터알럼 검색조건 추가여부
    private String countAlertYn;

    private Integer total;
    private Integer pageSize = 5;
	private Integer pageIndex = 1;
	private Integer maxPage = 0;


	/**
	 * @return the viewRole
	 */
	public Integer getViewRole() {
		return viewRole;
	}
	/**
	 * @param viewRole the viewRole to set
	 */
	public void setViewRole(Integer viewRole) {
		this.viewRole = viewRole;
	}
	/**
	 * @return the userId
	 */
	public String getUserId() {
		return userId;
	}
	/**
	 * @param userId the userId to set
	 */
	public void setUserId(String userId) {
		this.userId = userId;
	}
	/**
	 * @return the userNm
	 */
	public String getUserNm() {
		return userNm;
	}
	/**
	 * @param userNm the userNm to set
	 */
	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}

	/**
	 * @return the cm06VO
	 */
	public Cm06VO getCm06VO() {
		return cm06VO;
	}
	/**
	 * @param cm06vo the cm06VO to set
	 */
	public void setCm06VO(Cm06VO cm06vo) {
		cm06VO = cm06vo;
	}
	/**
	 * @return the smsId
	 */
	public String getSmsId() {
		return smsId;
	}
	/**
	 * @param smsId the smsId to set
	 */
	public void setSmsId(String smsId) {
		this.smsId = smsId;
	}
	/**
	 * @return the fileId
	 */
	public String getFileId() {
		return fileId;
	}
	/**
	 * @param fileId the fileId to set
	 */
	public void setFileId(String fileId) {
		this.fileId = fileId;
	}
	/**
	 * @return the alertId
	 */
	public String getAlertId() {
		return alertId;
	}
	/**
	 * @param alertId the alertId to set
	 */
	public void setAlertId(String alertId) {
		this.alertId = alertId;
	}
	/**
	 * @return the apprId
	 */
	public String getApprId() {
		return apprId;
	}
	/**
	 * @param apprId the apprId to set
	 */
	public void setApprId(String apprId) {
		this.apprId = apprId;
	}
	/**
	 * @return the cm07VO
	 */
	public Cm07VO getCm07VO() {
		return cm07VO;
	}
	/**
	 * @param cm07vo the cm07VO to set
	 */
	public void setCm07VO(Cm07VO cm07vo) {
		cm07VO = cm07vo;
	}
	/**
	 * @return the cm11VO
	 */
	public Cm11VO getCm11VO() {
		return cm11VO;
	}
	/**
	 * @param cm11vo the cm11VO to set
	 */
	public void setCm11VO(Cm11VO cm11vo) {
		cm11VO = cm11vo;
	}
	/**
	 * @return the createId
	 */
	public String getCreateId() {
		return createId;
	}
	/**
	 * @param createId the createId to set
	 */
	public void setCreateId(String createId) {
		this.createId = createId;
	}
	/**
	 * @return the createDate
	 */
	public String getCreateDate() {
		return createDate;
	}
	/**
	 * @param createDate the createDate to set
	 */
	public void setCreateDate(String createDate) {
		this.createDate = createDate;
	}
	/**
	 * @return the updateId
	 */
	public String getUpdateId() {
		return updateId;
	}
	/**
	 * @param updateId the updateId to set
	 */
	public void setUpdateId(String updateId) {
		this.updateId = updateId;
	}
	/**
	 * @return the updateDate
	 */
	public String getUpdateDate() {
		return updateDate;
	}
	/**
	 * @param updateDate the updateDate to set
	 */
	public void setUpdateDate(String updateDate) {
		this.updateDate = updateDate;
	}
	/**
	 * @return the pageSize
	 */
	public Integer getPageSize() {
		return pageSize;
	}
	/**
	 * @param pageSize the pageSize to set
	 */
	public void setPageSize(Integer pageSize) {
		this.pageSize = pageSize;
	}
	/**
	 * @return the pageIndex
	 */
	public Integer getPageIndex() {
		return pageIndex;
	}
	/**
	 * @param pageIndex the pageIndex to set
	 */
	public void setPageIndex(Integer pageIndex) {
		this.pageIndex = pageIndex;
	}
	/**
	 * @return the maxPage
	 */
	public Integer getMaxPage() {
		return maxPage;
	}
	/**
	 * @param maxPage the maxPage to set
	 */
	public void setMaxPage(Integer maxPage) {
		this.maxPage = maxPage;
	}
	/**
	 * @return the viewMode
	 */
	public String getViewMode() {
		return viewMode;
	}
	/**
	 * @param viewMode the viewMode to set
	 */
	public void setViewMode(String viewMode) {
		this.viewMode = viewMode;
	}
	/**
	 * @return the total
	 */
	public Integer getTotal() {
		return total;
	}
	/**
	 * @param total the total to set
	 */
	public void setTotal(Integer total) {
		this.total = total;
	}
	/**
	 * @return the countAlertYn
	 */
	public String getCountAlertYn() {
		return countAlertYn;
	}
	/**
	 * @param countAlertYn the countAlertYn to set
	 */
	public void setCountAlertYn(String countAlertYn) {
		this.countAlertYn = countAlertYn;
	}
	/**
	 * @return the srcMenuCd
	 */
	public String getSrcMenuCd() {
		return srcMenuCd;
	}
	/**
	 * @param srcMenuCd the srcMenuCd to set
	 */
	public void setSrcMenuCd(String srcMenuCd) {
		this.srcMenuCd = srcMenuCd;
	}

}