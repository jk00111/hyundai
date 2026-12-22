package iit.hdwp.sc.service.impl;

import java.util.List;

import iit.hdwp.sc.dao.Sc03DAO;
import iit.hdwp.sc.service.Sc03Service;
import iit.hdwp.sc.vo.Sc03VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sc03ServiceImpl extends EgovAbstractServiceImpl implements Sc03Service {

	@Autowired
	private Sc03DAO sc03DAO;

	@Override
	public List<Sc03VO> selectAcitMsrList(EgovMap map) throws Exception {
		return sc03DAO.selectAcitMsrList(map);
	}

	@Override
	public EgovMap selectSc0301IDetail(EgovMap map) throws Exception {
		return sc03DAO.selectSc0301IDetail(map);
	}

	@Override
	public List<Sc03VO> selectSc0301IDetailList(EgovMap map) throws Exception {
		return sc03DAO.selectSc0301IDetailList(map);
	}

	@Override
	public List<Sc03VO> selectSc0301IBrandList(EgovMap map) throws Exception {
		return sc03DAO.selectSc0301IBrandList(map);
	}

	@Override
	public int sc0301ISave(EgovMap map) throws Exception {
		if(map.get("saveType") != null && map.get("saveType").equals("noData")) {
			//msr delete / dtl delete
			if(map.get("acitMsrIdx") != null && !"".equals(map.get("acitMsrIdx"))) {
				sc03DAO.deleteScAcitMsrDtlAll(map);
				sc03DAO.deleteScAcitMsr(map);
				//return줄 값은 null
				map.put("acitMsrIdx", 0);
			}
		} else {
			//MSR저장
			if(map.get("acitMsrIdx") != null && !"".equals(map.get("acitMsrIdx"))) {
				//update
				sc03DAO.updateScAcitMsr(map);
			} else {
				//insert
				sc03DAO.insertScAcitMsr(map);
			}
			if(map.get("delGridList") != null)
				sc03DAO.delScAcitMsrDtl(map);
			if(map.get("addGridList") != null)
				sc03DAO.insertScAcitMsrDtl(map);
			if(map.get("updateGridList") != null)
				sc03DAO.updateScAcitMsrDtl(map);
		}
		return Integer.parseInt(map.get("acitMsrIdx").toString());
	}

	@Override
	public boolean sc0301ICheckSave(EgovMap map) throws Exception {
		boolean value = true;
		List<Sc03VO> list = sc03DAO.sc0301ICheckSave(map);
		if(list != null && list.size() > 0)
			value = false;
		return value;
	}

}
