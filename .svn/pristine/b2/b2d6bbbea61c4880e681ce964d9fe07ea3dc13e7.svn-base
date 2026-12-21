package iit.hdLims.dc.service;

import iit.hdLims.dc.vo.Dc01VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Dc01Service {

	public int dc0101MSave(EgovMap map) throws Exception;

	public List<Dc01VO> selectDcDocLst(EgovMap map) throws Exception;

	public List<Dc01VO> selectDcDocHisLst(EgovMap map) throws Exception;

	public int doc0101MhisSave(EgovMap map) throws Exception;

	public int doc0101MhisDel(EgovMap map) throws Exception;

	public int doc0101MDel(EgovMap map) throws Exception;

	public int dcApprSave(EgovMap map)throws Exception;//승인요청

	public int dcApprDtlSave(EgovMap map)throws Exception;//승인요청상세

	public int dcApprDtlPosSave(EgovMap map)throws Exception;//결재위치 업데이트

	public int dcApprIdSave(EgovMap map)throws Exception;//결재ID 업데이트

	public List<Dc01VO> apprNameList(EgovMap egovMap) throws Exception;
}
