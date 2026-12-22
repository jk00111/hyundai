package iit.hdLims.dc.service.impl;

import java.util.List;

import iit.hdLims.dc.dao.Dc04DAO;
import iit.hdLims.dc.service.Dc04Service;
import iit.hdLims.dc.vo.Dc01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
@Service
public class Dc04ServiceImpl extends EgovAbstractServiceImpl implements Dc04Service{

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Dc04DAO dc04DAO;

	@Override
	public List<Dc01VO> dcSelectAppr(EgovMap egovMap) throws Exception {
		return dc04DAO.dcSelectAppr(egovMap);
	}

	@Override
	public int dcApprUpdate(EgovMap map) throws Exception {
		/*대결 및 승인*/
		return dc04DAO.dcApprUpdate(map);
	}

	@Override
	public Dc01VO apprDcSelectSeq(EgovMap egovMap) throws Exception {
		return dc04DAO.apprDcSelectSeq(egovMap);
	}

	@Override
	public Dc01VO userOutYnSelect(EgovMap egovMap) throws Exception {
		return dc04DAO.userOutYnSelect(egovMap);
	}

	@Override
	public int dcApprBack2(EgovMap map) {
		return dc04DAO.dcApprBack2(map);
	}
	@Override
	public int dcApprBack(EgovMap map) {
		return dc04DAO.dcApprBack(map);
	}

	@Override
	public int dcApprUpdateOutY(EgovMap map) {
		return dc04DAO.dcApprUpdateOutY(map);
	}

	@Override
	public Dc01VO selectMaxSeq(EgovMap egovMap) throws Exception {
		return dc04DAO.selectMaxSeq(egovMap);
	}

	@Override
	public int dcApprCplUpdate(EgovMap map) {
		return dc04DAO.dcApprCplUpdate(map);
	}

	@Override
	public List<Dc01VO> apprDcSelect(EgovMap egovMap) throws Exception {
		return dc04DAO.apprDcSelect(egovMap);
	}

	@Override
	public Dc01VO apprUserSelect(EgovMap egovMap) throws Exception {
		return dc04DAO.apprUserSelect(egovMap);
	}
}
