Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204333;
	b=rFCwFYsDVw1634DPBqShe79GeehRKxSHw7TP9ewp7gpgQ4V93J0rCaQw2UiV5oDZS6/m
	 Jxm6hwHKDGSbRcQ/klJJtaobzZaxUzrlBq/L2enpJDQOXjVew9zlos796AkgT35L+AB2h
	 MnheC9ZpBRK1oiG07WZ/lYVKenM2kGj6Zyb1cnzXLY3hvQ9wdoFKjHw0PIPfKYFbJtAYD
	 bwBQNXue2Y+5lvZC3DcHUCmiQC5Sbx2gcUm2egpHf/O69wqpmk771p7TeEaPNmluJMp7z
	 JS+knPS1eA+7LBbr92W18FoHEo/vQmoPhq2DXMwTaVNJCgTUlhLHHlhL6gGKdqAIsAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204333;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=s3gTUBSKHbEfKVIWdTL7aoQee4hjar3Z0u47LY7+snY=;
	b=w7D9bRP9Bl3Kv97t9sIAVfBOsZ6ljHkxAGvc3QOwwP+nbwIAWBHmYRflQtkD6HvL82k7
	 nIQ5/o4NHrshwfxFDM886u6ImyAGd8+/MCEWyxesc7zoVLX27Fi5C+qYk4KiYex1xAt4s
	 QaJf/OmLLABdGG48MXKFqpPf3t7E75J53kneRVfkDAdvscWZe7NKHpf8Dwa2+MEPODdl4
	 dd8dDSemdQLRgcK6CKWKNhdw06RVCg4J3zez1tNM9vpW+WyuChD2608Y2+3OIpwwQRlVn
	 e5qxRWoBJ4VYHNxPHD5+ebnl8zzUTz5IvX1eIxqi05lFBbSeKhztkNXqYQo3eOgN3fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=dikQJwGj;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 007F3606A32D
	for <io-uring@vger.kernel.org>; Wed,  2 Dec 2026 09:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 007F3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=dikQJwGj
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261202093851epoutp04bebf32e3e425c78658982717a5c21029~tZlKWUnoY0190401904epoutp04S
	for <io-uring@vger.kernel.org>; Wed,  2 Dec 2026 09:38:51 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261202093851epoutp04bebf32e3e425c78658982717a5c21029~tZlKWUnoY0190401904epoutp04S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796204331;
	bh=s3gTUBSKHbEfKVIWdTL7aoQee4hjar3Z0u47LY7+snY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dikQJwGjT9ON7X/XujhEzy/hHxfUvVYgLG3eTVFlN1Iiojlx5LeeMBwYmlq5EhIPW
	 PS8QZ4454Gc9yibRFySIosxIsEkeMTObsO+HM0E/iVduq7sdMicAw2TA+LM++h5wmV
	 WK0nmjV62Gi6uS/DxDuWziJNfbxKRxFXnqDfs6OA=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261202093850epcas5p4c68c39182e86ab1fe156b2916e0b7c4e~tZlJy4zIQ2480924809epcas5p4l;
	Wed,  2 Dec 2026 09:38:50 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.91]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jfXkx549nz3hhT9; Wed,  2 Dec
	2026 09:38:49 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202085211epcas5p22ffbf44d8df8d8955563e5f3d449194e~tY8aYSBV-2690826908epcas5p2U;
	Wed,  2 Dec 2026 08:52:10 +0000 (GMT)
Received: from localhost.localdomain (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261202085209epsmtip1da7037d54a23e022f87eae4660eb5248~tY8ZF6n3k1504915049epsmtip1T;
	Wed,  2 Dec 2026 08:52:09 +0000 (GMT)
From: Anuj Gupta <anuj20.g@samsung.com>
To: axboe@kernel.dk, asml.silence@gmail.com, kbusch@kernel.org, hch@lst.de,
	sagi@grimberg.me
Cc: io-uring@vger.kernel.org, linux-nvme@lists.infradead.org,
	linux-block@vger.kernel.org, joshi.k@samsung.com, anuj20.g@samsung.com
Subject: [PATCH v5 3/4] block: map dma-buf iterators in
 blk_rq_map_user_iov()
Date: Wed,  2 Dec 2026 14:21:05 +0530
Message-Id: <20261202085106.2566419-4-anuj20.g@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202085106.2566419-1-anuj20.g@samsung.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261202085211epcas5p22ffbf44d8df8d8955563e5f3d449194e
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261202085211epcas5p22ffbf44d8df8d8955563e5f3d449194e
References: <20261202085106.2566419-1-anuj20.g@samsung.com>
	<CGME20261202085211epcas5p22ffbf44d8df8d8955563e5f3d449194e@epcas5p2.samsung.com>

A dma-buf iterator can't fall back to a bounce copy, so map it directly
with blk_rq_map_user_bvec(), which already handles it through
bio_iov_iter_set(). Fail with -EINVAL where a copy would otherwise be
needed, and update the blk_rq_map_user_bvec() comment to match.

Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 block/blk-map.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/block/blk-map.c b/block/blk-map.c
index 7369aba74771..a65b255b229c 100644
--- a/block/blk-map.c
+++ b/block/blk-map.c
@@ -459,7 +459,7 @@ int blk_rq_append_bio(struct request *rq, struct bio *bio)
 }
 EXPORT_SYMBOL(blk_rq_append_bio);
 
-/* Prepare bio for passthrough IO given ITER_BVEC iter */
+/* Prepare a bio for passthrough I/O from a directly mapped iterator. */
 static int blk_rq_map_user_bvec(struct request *rq, const struct iov_iter *iter)
 {
 	unsigned int max_bytes = rq->q->limits.max_hw_sectors << SECTOR_SHIFT;
@@ -506,6 +506,19 @@ int blk_rq_map_user_iov(struct request_queue *q, struct request *rq,
 	struct iov_iter i;
 	int ret = -EINVAL;
 
+	if (iov_iter_is_dmabuf_map(iter)) {
+		if (map_data || (iov_iter_alignment(iter) & align))
+			return -EINVAL;
+		ret = blk_rq_map_user_bvec(rq, iter);
+		/*
+		 * -EREMOTEIO asks the caller to fall back to a bounce copy,
+		 * which a dma-buf can't do.
+		 */
+		if (ret == -EREMOTEIO)
+			ret = -EINVAL;
+		return ret;
+	}
+
 	if (map_data)
 		copy = true;
 	else if (iov_iter_alignment(iter) & align)
-- 
2.25.1

