package iit.hdLims.ad.service.impl;

import java.util.List;

import iit.hdLims.ad.dao.Ad02DAO;
import iit.hdLims.ad.service.Ad02Service;
import iit.hdLims.ad.vo.Ad01VO;
import iit.hdLims.cm.dao.Cm02DAO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ad02ServiceImpl extends EgovAbstractServiceImpl implements Ad02Service {
	@Autowired
	private Ad02DAO ad02DAO;
	@Autowired
	private Cm02DAO cm02DAO;

	@Override
	public List<Ad01VO> selectItmSmpLst(EgovMap map) throws Exception {
		return ad02DAO.selectItmSmpLst(map);
	}

	@Override
	public List<Ad01VO> selectPopSmpList(EgovMap map) throws Exception {
		return ad02DAO.selectPopSmpList(map);
	}

	@Override
	public int updateAdItmDiarFileIdLst(EgovMap map) throws Exception {
		int value = 0;
		value = ad02DAO.updateAdItmDiarFileIdLst(map);
		value = 1;
		return value;
	}

	@Override
	public int deleteAdItmDiarFileId(EgovMap map) throws Exception {
		int value = 0;
		value = ad02DAO.deleteAdItmDiarFileId(map);
		if(value > 0) {
			if(ad02DAO.selectAdDiarFileIdCnt(map) <= 0) {
				cm02DAO.deleteDiarFile(map);
			}
		}
		return value;
	}

	@Override
	public List<Ad01VO> selectAddInfoList(EgovMap map) throws Exception {
		return ad02DAO.selectAddInfoList(map);
	}

	@Override
	public int deleteAddInfoList(EgovMap map) throws Exception {
		return ad02DAO.deleteAddInfoList(map);
	}

	@Override
	public int insertAddInfoList(EgovMap map) throws Exception {
		return ad02DAO.insertAddInfoList(map);
	}

	@Override
	public int updateAddInfoList(EgovMap map) throws Exception {
		return ad02DAO.updateAddInfoList(map);
	}
}
