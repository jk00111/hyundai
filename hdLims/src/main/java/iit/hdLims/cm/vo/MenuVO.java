package iit.hdLims.cm.vo;


/* =========================================================
 *   Table Name    : CM_MENU
 *   Description   :
 *   Creation Date : 2016-02-11
 *   VO Gen Sql    : 김도영
 * ========================================================= */
public class MenuVO extends CommonVO {

	private String menuCd          ; /*                          CHAR(6)        */
    private String menuNm          ; /*                          VARCHAR2(40)   */
    private String menuDesc        ; /*                          VARCHAR2(100)  */
    private String useAt           ; /*                          VARCHAR2(1)    */
    private String dispOrder       ; /*                          NUMBER(22)     */
    private String menuUrl         ; /*                          VARCHAR2(100)  */
    private String upperMenuCd     ; /*                          CHAR(6)        */
    private String upperMenuNm;
    private String rootKey;
    private String auditYn;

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
	 * @return the menuDesc
	 */
	public String getMenuDesc() {
		return menuDesc;
	}
	/**
	 * @param menuDesc the menuDesc to set
	 */
	public void setMenuDesc(String menuDesc) {
		this.menuDesc = menuDesc;
	}
	/**
	 * @return the useAt
	 */
	public String getUseAt() {
		return useAt;
	}
	/**
	 * @param useAt the useAt to set
	 */
	public void setUseAt(String useAt) {
		this.useAt = useAt;
	}


	/**
	 * @return the dispOrder
	 */
	public String getDispOrder() {
		return dispOrder;
	}
	/**
	 * @param dispOrder the dispOrder to set
	 */
	public void setDispOrder(String dispOrder) {
		this.dispOrder = dispOrder;
	}
	/**
	 * @return the menuUrl
	 */
	public String getMenuUrl() {
		return menuUrl;
	}
	/**
	 * @param menuUrl the menuUrl to set
	 */
	public void setMenuUrl(String menuUrl) {
		this.menuUrl = menuUrl;
	}

	/**
	 * @return the upperMenuCd
	 */
	public String getUpperMenuCd() {
		return upperMenuCd;
	}
	/**
	 * @param upperMenuCd the upperMenuCd to set
	 */
	public void setUpperMenuCd(String upperMenuCd) {
		this.upperMenuCd = upperMenuCd;
	}
	/**
	 * @return the rootKey
	 */
	public String getRootKey() {
		return rootKey;
	}
	/**
	 * @param rootKey the rootKey to set
	 */
	public void setRootKey(String rootKey) {
		this.rootKey = rootKey;
	}
	/**
	 * @return the upperMenuNm
	 */
	public String getUpperMenuNm() {
		return upperMenuNm;
	}
	/**
	 * @param upperMenuNm the upperMenuNm to set
	 */
	public void setUpperMenuNm(String upperMenuNm) {
		this.upperMenuNm = upperMenuNm;
	}

	/**
	 * @return the auditYn
	 */
	public String getAuditYn() {
		return auditYn;
	}
	/**
	 * @param auditYn the auditYn to set
	 */
	public void setAuditYn(String auditYn) {
		this.auditYn = auditYn;
	}
}