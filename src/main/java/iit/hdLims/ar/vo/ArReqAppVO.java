package iit.hdLims.ar.vo;

import java.util.List;

import iit.hdLims.cm.vo.CommonVO;


//import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
//import com.fasterxml.jackson.annotation.JsonView;

public class ArReqAppVO extends CommonVO {
    private String reqNo           ; /* 의뢰번호                 VARCHAR2(9)    */
    private List<ArReqAppVO> list;
	/**
	 * @return the reqNo
	 */
	public String getReqNo() {
		return reqNo;
	}
	/**
	 * @param reqNo the reqNo to set
	 */
	public void setReqNo(String reqNo) {
		this.reqNo = reqNo;
	}
	/**
	 * @return the list
	 */
	public List<ArReqAppVO> getList() {
		return list;
	}
	/**
	 * @param list the list to set
	 */
	public void setList(List<ArReqAppVO> list) {
		this.list = list;
	}

}