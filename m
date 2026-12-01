Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112488;
	b=MFrNlcQ96y7PnjJxJRer7iWF97uXMQ49D1lbgbx2EYtG1I3Kqy5O3MbeFb3lAtUXG2ph
	 nUkCvCaxl7MRg1cBjxBdSvpdmGGjeZto+WrlsGYSY8XlDXDTKiO5fsvfck9mPAYt7gb3Q
	 /382ZLVVHQBBHdQ+Foh00eymtkeplGRMcTZV3/sylxNTVWggSFcWNhCM0TEi+4EIX50xv
	 coll3VXziboOlxwspC/Pwb/oWDBhJ7x1NJ0jTnNdX0aW9bvWausJKleGldDP+Trkjxsu3
	 o3M6S0+Wpvvc3i+MHRz7ieH+FD6MQcS6sbr8dlKsaRAUN110sPFV6jIojXtcD4gAVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mzrCCS2hC8JYeipd5oU5ai9VNT88Y3tzjoSXclxahA4=;
	b=p+kPqvjCc0t7nfu0GTyeYh/qV8xoaMv70otf3NGrDCROWIMJgcOA0voAhT99KWZcosRj
	 Dq036mwydWL2nuftOsy1BQRIH78UzRSpk8j6vLzCvXvyY9v0InxNgVimGOq7slRknKXAf
	 +t12C6qQ2XinASjjXQRjLt9LfCka+pOVgQ8F9xe6Op36vocQoUg8LUmYdD14qRWk3UzFa
	 1qZ7zMdZ+pc7EgXSei55FEF3KjLIeAeQQZjwD1zpCmDyf0dVutlQgyLVbE9nelgYFlfLh
	 XafbzGeoOMoQ9whQFLQ2Z+CBaHHy8AXe6stKUDqubLrtRJJRaS2F2R7VJP1CVjVjVyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lb8seMhT;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D89F606A320
	for <outreachy@lists.linux.dev>; Tue,  1 Dec 2026 08:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D89F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lb8seMhT
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385c497bf94so15746160eec.1
        for <outreachy@lists.linux.dev>; Tue, 01 Dec 2026 00:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112487; x=1796717287; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzrCCS2hC8JYeipd5oU5ai9VNT88Y3tzjoSXclxahA4=;
        b=lb8seMhT+CQqidhAfCzD6qzSV0hO7bGAwxra2gqlPTCEYmO4uvP8qRd49ToSmB9Z6v
         qLRWX9cJXYJPIj7GDllftPyKH89PF0YDVKo+b7ww/aLIJ3DIQO/7HFS0XUGLyiny6t2X
         /CT0GO6SXkRJVB3TSSrN+Zokvag/lb3q8BTHFpwRTzrIt2huWzvAGrenhO2Q48XuQjKu
         caYu7LPQXo1pHTFxB+M/zEv3R2iS495DDqqYPPKeYLhdhf8wvklmJ3TKZAFoWD/nrsP0
         hwzQoDKkyD0TfEVh4Jt+m7pRo/Vvs0lzIoxi9rH0PW8BRxX4b1i6PGFFeXNFfOVbwgCh
         xq+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112487; x=1796717287;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzrCCS2hC8JYeipd5oU5ai9VNT88Y3tzjoSXclxahA4=;
        b=sWQJMPJ0HeS3LFrbHUhfq+McFXz6qQFqEUV0VXW7juOMgSVswOBvq0Tr+l+wHaytai
         zweOoO8o1CKBJq/0CA0cN9DakTP/YOcd8LvUM2EaJK2r9rtvMHX/E20Lg1wvrtruU6vi
         X2J2D3m5peiSRuQtgMqKkv53T/xmmUznAhL0cvSNytvRmyDq2pwcpWNflXkcQGIijj9H
         smU6yICOJwoWeeSKPK76QLJ8A6c6gRW6mGU+/Pw6VcJj91r4MLWkDuqyjy790GXzAxwl
         icMcg5/deoFIdh/ZfkjW3eIJsoxk2jwqhTFL+S3mSbgFrc7UzvGU5VvenfP9B9wzPT4M
         IH0g==
X-Forwarded-Encrypted: i=1; AL+hErEBs9L76TnLIWerlQAODi3cOXwK93RXD85fzqif5iBlkW/awZjy/kV5+v2igC9smIeGLeEzrtkgYv4=@lists.linux.dev
X-Gm-Message-State: APuU4Z92o70KtTrlMR+KHpAvmw4Kb0FuLIJQm1rhjoIP4hVCjX03LN4y
	jFxzVsZWPcgOzJd86Ye+dhJFptc4EgsbZdiJphRCPfy/bkbHwhIry6+C
X-Gm-Gg: AZFdTZeEGTHS1O21QMdeiapVWS8VOgjRLuF9L2wZ47nSuWdvQUDTEsJuENYgBQaZtsI
	WFTX1aDhOB9XeML4ZG+7I5AjeqmiWRjM2KZaGkExvuBCQKFQdNQIZsLEjbhqAcvDU2/zlhL2Fp2
	tNHSuBORCFg1sAkaOeXRG11bo9EgkYg2f06mVEloP+xemXVzy3aTKmKx9TQH2HhmruxaKP8TpQv
	xD/nSDj23f0N4//DRTOmgwil30hiEdAQdrwP+QIgi7zD7ghIXbUgpHO6ohZgl9T8HqGrOCw2HXy
	05Cv328z6Ie7Gllk18MMFtFQXuAP4144SiztXQ17Cp1QWVrl54n9dlKnVPorEmrcQGt+D2MiPFd
	dQb/x0IIDL098of49ACiEyzmAXGhIzgTUSzlLn8HtsmkQxbZ3H6uD5Kf2KWhzVGHbuvQwNpYGTl
	T4nAi0UBRuElIEf3ZL5ycOnsBBgYUYjoaW6c41VAgIHwVPWVoiuA2dTgEW5gio+zsQVAhPlanv0
	hpAXVZTCnICbXZRvq3020W7S7F2hoZf4+OwSE+zz+LiozqY5W6a2Jq/PqMZKUG/eN4z6FrjhYvG
	SLV2uwky/1eIiECD3LVioCF5kPtFkeOyY7V9Vw==
X-Received: by 2002:a05:7301:4606:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-3856f54aecbmr36437775eec.27.1796112487119;
        Tue, 01 Dec 2026 00:08:07 -0800 (PST)
Received: from user.. ([2405:201:c052:b08b:4893:b36e:5630:db93])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm39159008eec.4.2026.12.01.00.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:08:06 -0800 (PST)
From: pavankumaryalagada@gmail.com
To: trondmy@kernel.org
Cc: anna@kernel.org,
	linux-nfs@vger.kernel.org,
	rostedt@goodmis.org,
	julianbraha@gmail.com,
	outreachy@lists.linux.dev,
	Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>,
	Steven Rostedt <rostedt@goomis.org>
Subject: [PATCH v5] nfs: Only define atomic open tracepoints when NFSv4 is enabled
Date: Tue,  1 Dec 2026 13:37:57 +0530
Message-ID: <20261201080757.16552-1-pavankumaryalagada@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: outreachy@lists.linux.dev
List-Id: <outreachy.lists.linux.dev>
List-Post: <mailto:outreachy@lists.linux.dev>
List-Help: <mailto:outreachy+help@lists.linux.dev>
List-Subscribe: <mailto:outreachy+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:outreachy+unsubscribe@lists.linux.dev>
List-Owner: <mailto:outreachy+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>

Tracepoint definitions consume kernel memory even when they are not
used. When tracepoints are only used in code compiled under a specific
configuration, their definitions should also be guarded by the same
configuration to avoid wasting memory.

The nfs_atomic_open_enter and nfs_atomic_open_exit tracepoints are
only used in nfs_atomic_open(), which is compiled only when
CONFIG_NFS_V4 is enabled. Guard their definitions with
the same config to avoid unused tracepoints and reduce memory usage
by approximately 8 KiB.

Fixes: 6e0d0be715fe ("NFS: Add event tracing for generic NFS lookups")
Signed-off-by: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>
Reviewed-by: Steven Rostedt <rostedt@goomis.org>
---
v5:
- Add Reviewed-by tag from Steven Rostedt.

v4:
- Clarify the commit message as suggested by Steven.

v3:
- Clarify why unused tracepoint definitions waste memory and include
  the measured memory reduction.

v2:
- Explain why the tracepoint definitions should be guarded.

v1: https://lore.kernel.org/outreachy/E78430D8-5F7C-47FD-ADE7-6AA995F88A53@inria.fr/T/#t
---
 fs/nfs/nfstrace.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
index a32c76df72db..0cd73f2d6a0f 100644
--- a/fs/nfs/nfstrace.h
+++ b/fs/nfs/nfstrace.h
@@ -514,6 +514,7 @@ DEFINE_NFS_LOOKUP_EVENT(nfs_readdir_lookup);
 DEFINE_NFS_LOOKUP_EVENT(nfs_readdir_lookup_revalidate_failed);
 DEFINE_NFS_LOOKUP_EVENT_DONE(nfs_readdir_lookup_revalidate);
 
+#if IS_ENABLED(CONFIG_NFS_V4)
 TRACE_EVENT(nfs_atomic_open_enter,
 		TP_PROTO(
 			const struct inode *dir,
@@ -590,6 +591,7 @@ TRACE_EVENT(nfs_atomic_open_exit,
 			__get_str(name)
 		)
 );
+#endif /* CONFIG_NFS_V4 */
 
 TRACE_EVENT(nfs_create_enter,
 		TP_PROTO(
-- 
2.43.0

