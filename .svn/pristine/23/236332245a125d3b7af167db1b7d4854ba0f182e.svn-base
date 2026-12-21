package iit.hdLims.ar.service.impl;

import java.util.List;

import iit.hdLims.ar.dao.Ar17DAO;
import iit.hdLims.ar.service.Ar17Service;
import iit.hdLims.ar.vo.ArReqVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
@Service
public class Ar17ServiceImpl extends EgovAbstractServiceImpl implements Ar17Service{
	@Autowired
	private Ar17DAO ar17DAO;

	@Override
	public List<ArReqVO> selectListReqReport(EgovMap egovMap) throws Exception {
		return ar17DAO.selectListReqReport(egovMap);
	}
}
