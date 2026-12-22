package iit.hdwp.mn.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import iit.hdwp.cm.vo.CommonVO;

@JsonIgnoreProperties(ignoreUnknown=true)
public class MainbrdLstVO extends CommonVO {
	private String mainInfoSe;
	private String alertSe;
	private String linkUrl;
	private String tagNm;
	private String subject;
	private String menuCd;
	private String menuNm;
	private String alertCl;
	private String strDt;
	private String notiYn;

	private Integer linkKey;
	private Integer sc01Cnt; //체크리스트
	private Integer sc02Cnt; //일일점검
	private Integer lm01Cnt; //표시사항
	private Integer ap01Cnt; //결재
	private Integer ra03Cnt; //분석결과
	private List<MainbrdLstVO> lawordList; //법령정보
	private List<MainbrdLstVO> issueList;  //위생이슈
	private List<MainbrdLstVO> impisList;  //수입검사강화
	private List<MainbrdLstVO> auintList;  //유권해석

	/**
	 * @return the alertSe
	 */
	public String getAlertSe() {
		return alertSe;
	}
	/**
	 * @param alertSe the alertSe to set
	 */
	public void setAlertSe(String alertSe) {
		this.alertSe = alertSe;
	}
	/**
	 * @return the linkUrl
	 */
	public String getLinkUrl() {
		return linkUrl;
	}
	/**
	 * @param linkUrl the linkUrl to set
	 */
	public void setLinkUrl(String linkUrl) {
		this.linkUrl = linkUrl;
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
	 * @return the tagNm
	 */
	public String getTagNm() {
		return tagNm;
	}
	/**
	 * @param tagNm the tagNm to set
	 */
	public void setTagNm(String tagNm) {
		this.tagNm = tagNm;
	}
	/**
	 * @return the menuCd
	 */
	public String getMenuCd() {
		return menuCd;
	}
	/**
	 * @param menuCd the menuCd to set
	 */
	public void setMenuCd(String menuCd) {
		this.menuCd = menuCd;
	}
	/**
	 * @return the menuNm
	 */
	public String getMenuNm() {
		return menuNm;
	}
	/**
	 * @param menuNm the menuNm to set
	 */
	public void setMenuNm(String menuNm) {
		this.menuNm = menuNm;
	}
	/**
	 * @return the alertCl
	 */
	public String getAlertCl() {
		return alertCl;
	}
	/**
	 * @param alertCl the alertCl to set
	 */
	public void setAlertCl(String alertCl) {
		this.alertCl = alertCl;
	}

	/**
	 * @return the mainInfoSe
	 */
	public String getMainInfoSe() {
		return mainInfoSe;
	}
	/**
	 * @param mainInfoSe the mainInfoSe to set
	 */
	public void setMainInfoSe(String mainInfoSe) {
		this.mainInfoSe = mainInfoSe;
	}
	/**
	 * @return the linkKey
	 */
	public Integer getLinkKey() {
		return linkKey;
	}
	/**
	 * @param linkKey the linkKey to set
	 */
	public void setLinkKey(Integer linkKey) {
		this.linkKey = linkKey;
	}
	/**
	 * @return the sc01Cnt
	 */
	public Integer getSc01Cnt() {
		return sc01Cnt;
	}
	/**
	 * @param sc01Cnt the sc01Cnt to set
	 */
	public void setSc01Cnt(Integer sc01Cnt) {
		this.sc01Cnt = sc01Cnt;
	}
	/**
	 * @return the sc02Cnt
	 */
	public Integer getSc02Cnt() {
		return sc02Cnt;
	}
	/**
	 * @param sc02Cnt the sc02Cnt to set
	 */
	public void setSc02Cnt(Integer sc02Cnt) {
		this.sc02Cnt = sc02Cnt;
	}
	/**
	 * @return the lm01Cnt
	 */
	public Integer getLm01Cnt() {
		return lm01Cnt;
	}
	/**
	 * @param lm01Cnt the lm01Cnt to set
	 */
	public void setLm01Cnt(Integer lm01Cnt) {
		this.lm01Cnt = lm01Cnt;
	}
	/**
	 * @return the ap01Cnt
	 */
	public Integer getAp01Cnt() {
		return ap01Cnt;
	}
	/**
	 * @param ap01Cnt the ap01Cnt to set
	 */
	public void setAp01Cnt(Integer ap01Cnt) {
		this.ap01Cnt = ap01Cnt;
	}
	/**
	 * @return the ra03Cnt
	 */
	public Integer getRa03Cnt() {
		return ra03Cnt;
	}
	/**
	 * @param ra03Cnt the ra03Cnt to set
	 */
	public void setRa03Cnt(Integer ra03Cnt) {
		this.ra03Cnt = ra03Cnt;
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
	 * @return the lawordList
	 */
	public List<MainbrdLstVO> getLawordList() {
		return lawordList;
	}
	/**
	 * @param lawordList the lawordList to set
	 */
	public void setLawordList(List<MainbrdLstVO> lawordList) {
		this.lawordList = lawordList;
	}
	/**
	 * @return the issueList
	 */
	public List<MainbrdLstVO> getIssueList() {
		return issueList;
	}
	/**
	 * @param issueList the issueList to set
	 */
	public void setIssueList(List<MainbrdLstVO> issueList) {
		this.issueList = issueList;
	}
	/**
	 * @return the impisList
	 */
	public List<MainbrdLstVO> getImpisList() {
		return impisList;
	}
	/**
	 * @param impisList the impisList to set
	 */
	public void setImpisList(List<MainbrdLstVO> impisList) {
		this.impisList = impisList;
	}
	/**
	 * @return the auintList
	 */
	public List<MainbrdLstVO> getAuintList() {
		return auintList;
	}
	/**
	 * @param auintList the auintList to set
	 */
	public void setAuintList(List<MainbrdLstVO> auintList) {
		this.auintList = auintList;
	}
	/**
	 * @return the notiYn
	 */
	public String getNotiYn() {
		return notiYn;
	}
	/**
	 * @param notiYn the notiYn to set
	 */
	public void setNotiYn(String notiYn) {
		this.notiYn = notiYn;
	}

}
