package iit.hdwp.sc.service.impl;

import java.util.List;

import iit.hdwp.sc.dao.Sc04DAO;
import iit.hdwp.sc.service.Sc04Service;
import iit.hdwp.sc.vo.Sc04VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sc04ServiceImpl extends EgovAbstractServiceImpl implements Sc04Service {

	@Autowired
	private Sc04DAO sc04DAO;

	@Override
	public List<Sc04VO> selectTprtMsrList(EgovMap map) throws Exception {
		return sc04DAO.selectTprtMsrList(map);
	}

	@Override
	public Sc04VO selectSc0401IDetail(EgovMap map) throws Exception {
		return sc04DAO.selectSc0401IDetail(map);
	}

	@Override
	public int sc0401ISave(EgovMap map) throws Exception {
		System.out.println(map.get("saveType"));
		if(map.get("saveType") != null && map.get("saveType").equals("noData")) {
			//msr delete / dtl delete
			if(map.get("tprtMsrIdx") != null && !"".equals(map.get("tprtMsrIdx"))) {
				sc04DAO.deleteScTprtMsrDtlAll(map);
				sc04DAO.deleteScTprtMsr(map);
				//return줄 값은 null
				map.put("tprtMsrIdx", 0);
			}
		} else {
			//MSR저장
			if(map.get("tprtMsrIdx") != null && !"".equals(map.get("tprtMsrIdx"))) {
				//update
				sc04DAO.updateScTprtMsr(map);
			} else {
				//insert
				sc04DAO.insertScTprtMsr(map);
			}
			if(map.get("delGridList") != null)
				sc04DAO.delScTprtMsrDtl(map);
			if(map.get("addGridList") != null)
				sc04DAO.insertScTprtMsrDtl(map);
			if(map.get("updateGridList") != null)
				sc04DAO.updateScTprtMsrDtl(map);
		}
		return Integer.parseInt(map.get("tprtMsrIdx").toString());
	}

	@Override
	public List<Sc04VO> selectSc0401IDetailList(EgovMap map) throws Exception {
		return sc04DAO.selectSc0401IDetailList(map);
	}

	@Override
	public boolean sc0401ICheckSave(EgovMap map) throws Exception {
		boolean value = true;
		List<Sc04VO> list = sc04DAO.sc0401ICheckSave(map);
		if(list != null && list.size() > 0)
			value = false;
		return value;
	}

}
