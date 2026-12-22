package iit.hdLims.ad.dao;

import iit.hdLims.ad.vo.Ad01VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ad02DAO extends EgovAbstractMapper {

	public List<Ad01VO> selectItmSmpLst(EgovMap map) throws Exception {
		return selectList("ad02.selectItmSmpLst", map);
	}

	public List<Ad01VO> selectPopSmpList(EgovMap map) throws Exception {
		return selectList("ad02.selectPopSmpList", map);
	}

	public int updateAdItmDiarFileIdLst(EgovMap map) throws Exception {
		return update("ad02.updateAdItmDiarFileIdLst", map);
	}

	public int deleteAdItmDiarFileId(EgovMap map) throws Exception {
		return update("ad02.deleteAdItmDiarFileId", map);
	}

	public int selectAdDiarFileIdCnt(EgovMap map) throws Exception {
		return selectOne("ad02.selectAdDiarFileIdCnt", map);
	}

	public List<Ad01VO> selectAddInfoList(EgovMap map) {
		return selectList("ad02.selectAddInfoList", map);
	}

	public int deleteAddInfoList(EgovMap map) {
		return delete("ad02.deleteAddInfoList", map);
	}

	public int insertAddInfoList(EgovMap map) {
		return delete("ad02.insertAddInfoList", map);
	}

	public int updateAddInfoList(EgovMap map) {
		return delete("ad02.updateAddInfoList", map);
	}
}
