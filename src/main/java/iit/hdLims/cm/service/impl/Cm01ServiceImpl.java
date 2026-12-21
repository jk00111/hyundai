package iit.hdLims.cm.service.impl;

import iit.hdLims.cm.dao.Cm01DAO;
import iit.hdLims.cm.service.Cm01Service;
import iit.hdLims.cm.vo.CodeVO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm01ServiceImpl extends EgovAbstractServiceImpl implements Cm01Service {

	private static final Logger log = LogManager.getLogger();


	@Autowired
	private Cm01DAO cm01DAO;

	@Override
	public List<CodeVO> selectUpMenuList(EgovMap map) {
		return cm01DAO.selectUpMenuList(map);
	}

	@Override
	public List<CodeVO> selectCodeComboList(EgovMap map) throws Exception {
		return cm01DAO.selectCodeComboList(map);
	}

	@Override
	public List<CodeVO> selectbrand(EgovMap map) throws Exception {
		return cm01DAO.selectbrand(map);
	}

	@Override
	public List<CodeVO> selectDept(EgovMap map) throws Exception {
		return cm01DAO.selectDept(map);
	}

	@Override
	public List<CodeVO> selectParentDept(EgovMap map) throws Exception {
		return cm01DAO.selectParentDept(map);
	}

	@Override
	public List<CodeVO> selectLabDept(EgovMap map) throws Exception {
		return cm01DAO.selectLabDept(map);
	}

	@Override
	public List<CodeVO> selectCodeList(EgovMap map) throws Exception {
		return cm01DAO.selectCodeList(map);
	}

	@Override
	public List<CodeVO> selectListItmGrp(EgovMap map) throws Exception {
		return cm01DAO.selectListItmGrp(map);
	}

	@Override
	public List<CodeVO> selectListLabDept(EgovMap map) throws Exception {
		return cm01DAO.selectListLabDept(map);
	}

	@Override
	public List<CodeVO> selectDepLst(EgovMap map) throws Exception {
		return cm01DAO.selectDepLst(map);
	}

	@Override
	public List<CodeVO> selectListLabUsers(EgovMap map) throws Exception {
		return cm01DAO.selectListLabUsers(map);
	}

	@Override
	public List<CodeVO> selectListPrdBigOrder(EgovMap map) throws Exception {
		List<CodeVO> codeList = cm01DAO.selectListKaPrdBigOrder(map);
		codeList.addAll(cm01DAO.selectListKdPrdBigOrder(map));
		return codeList;
	}

}
