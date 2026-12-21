package iit.hdLims.ar.dao;

import iit.hdLims.ar.vo.ArItmVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar10DAO extends EgovAbstractMapper {

	/**
	 * @Method selectListInputItmGrp
	 * @Date 2016. 5. 16.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과입력 항목목록(그룹)
	 * @return List<ArItmVO>
	 */
	public List<ArItmVO> selectListInputItmGrp(EgovMap egovMap) throws Exception {
		return selectList("ar10.selectListInputItmGrp", egovMap);
	}

	/**
	 * @Method selectListInputSmpItm
	 * @Date 2016. 5. 16.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과입력 항목목록(시료_항목별)
	 * @return List<ArItmVO>
	 */
	public List<ArItmVO> selectListInputSmpItm(EgovMap egovMap) throws Exception {
		return selectList("ar10.selectListInputSmpItm", egovMap);
	}

}
