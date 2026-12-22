package iit.hdLims.mg.service.impl;

import java.util.List;

import iit.hdLims.mg.dao.Mg05DAO;
import iit.hdLims.mg.service.Mg05Service;
import iit.hdLims.mg.vo.Mg01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Mg05ServiceImpl extends EgovAbstractServiceImpl implements Mg05Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg05DAO mg05DAO;

	@Override
	public List<Mg01VO> gmEdmnSelectAppr(EgovMap egovMap) throws Exception {
		return mg05DAO.gmEdmnSelectAppr(egovMap);
	}

	@Override
	public List<Mg01VO> gmEdmnSelectApprOutY(EgovMap egovMap) throws Exception {
		return mg05DAO.gmEdmnSelectApprOutY(egovMap);
	}

	@Override
	public List<Mg01VO> apprGmSelect(EgovMap egovMap) throws Exception {
		return mg05DAO.apprGmSelect(egovMap);
	}

	@Override
	public Mg01VO apprGmSelectSeq(EgovMap egovMap) throws Exception {
		return mg05DAO.apprGmSelectSeq(egovMap);
	}


	@Override
	public int gmEdmnApprUpdate(EgovMap map) throws Exception {
		/*대결 및 승인*/
		return mg05DAO.gmEdmnApprUpdate(map);
	}

	@Override
	public int gmEdmnApprUpdateOutY(EgovMap map) {
		return mg05DAO.gmEdmnApprUpdateOutY(map);
	}

	@Override
	public int gmEdmnApprBack2(EgovMap map) {
		return mg05DAO.gmEdmnApprBack2(map);
	}
	@Override
	public int gmEdmnApprBack(EgovMap map) {
		return mg05DAO.gmEdmnApprBack(map);
	}
	@Override
	public int gmEdmnApprCplUpdate(EgovMap map) {
		return mg05DAO.gmEdmnApprCplUpdate(map);
	}

	@Override
	public Mg01VO selectMaxSeq(EgovMap egovMap) throws Exception {
		return mg05DAO.selectMaxSeq(egovMap);
	}

	@Override
	public Mg01VO userOutYnSelect(EgovMap egovMap) throws Exception {
		return mg05DAO.userOutYnSelect(egovMap);
	}
}
