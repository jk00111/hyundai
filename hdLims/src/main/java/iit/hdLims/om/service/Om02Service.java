package iit.hdLims.om.service;

import iit.hdLims.om.vo.Om02SubVO;
import iit.hdLims.om.vo.Om02VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Om02Service {

	public Boolean chkOmOrdrInfo(EgovMap map) throws Exception;

	public int omOrdrInfoSave(EgovMap map) throws Exception;

	public List<Om02VO> selectOmOrdrList(EgovMap map) throws Exception;

	public EgovMap selectOmOrdrDetail(EgovMap map) throws Exception;

	public List<Om02SubVO> selectOmOrdrFixList(EgovMap map) throws Exception;

	public EgovMap chkStateOmOrdrInfo(EgovMap map) throws Exception;

}
