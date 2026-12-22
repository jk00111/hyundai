package iit.hdwp.ra.dao;

import iit.hdwp.ra.vo.ArReqCmtVO;
import iit.hdwp.ra.vo.Ra04VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ra04DAO extends EgovAbstractMapper {


	/**
	 * @Method selectListReqRst
	 * @Date 2016. 6. 9.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 정기안전성검사 의뢰
	 * @return List<Ra04VO>
	 */
	public List<Ra04VO> selectListReqRst(EgovMap map) throws Exception {
		return selectList("ra04.selectListReqRst", map);
	}

	/**
	 * @Method selectListSmpRst
	 * @Date 2016. 6. 9.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 정기안정성검사 시료
	 * @return List<EgovMap>
	 */
	public List<EgovMap> selectListSmpRst(EgovMap map) throws Exception {
		return selectList("ra04.selectListSmpRst", map);
	}

	/**
	 * @Method selectListItmRst
	 * @Date 2016. 6. 9.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 정기안정성검사 항목
	 * @return List<EgovMap>
	 */
	public List<EgovMap> selectListItmRst(EgovMap map) throws Exception {
		return selectList("ra04.selectListItmRst", map);
	}

	public List<EgovMap> selectListItmRst2(EgovMap map) throws Exception {
		return selectList("ra04.selectListItmRst2", map);
	}

	/**
	 * @Method selectReqCmt
	 * @Date 2016. 6. 9.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석의견 조회
	 * @return ArReqCmtVO
	 */
	public ArReqCmtVO selectReqCmt(EgovMap egovMap) throws Exception {
		return (ArReqCmtVO) CommonUtil.mapToObject(selectOne("ra04.selectReqCmt", egovMap), ArReqCmtVO.class);
	}

	/**
	 * @Method updateReqCmt
	 * @Date 2016. 6. 9.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석의견 수정
	 * @return void
	 */
	public void updateReqCmt(EgovMap egovMap) throws Exception {
		update("ra04.updateReqCmt", egovMap);
	}
}
